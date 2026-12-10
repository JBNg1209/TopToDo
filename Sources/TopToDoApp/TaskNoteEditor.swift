import AppKit
import SwiftUI
import TopToDoCore

struct TaskNoteButton: View {
    let hasNote: Bool
    @Binding var isExpanded: Bool
    let strings: AppStrings
    let identifier: String

    var body: some View {
        let title = isExpanded ? strings.hideNote : strings.showNote
        Button {
            isExpanded.toggle()
        } label: {
            Image(systemName: hasNote ? "bubble.left.fill" : "bubble.left")
                .foregroundStyle(isExpanded ? Color.accentColor : Color.secondary)
        }
        .buttonStyle(.borderless)
        .help(title)
        .accessibilityLabel(title)
        .accessibilityValue(hasNote ? strings.hasNote : strings.emptyNote)
        .accessibilityIdentifier(identifier)
    }
}

struct TaskNoteEditor: View {
    let note: [TodoNoteRun]?
    let strings: AppStrings
    let metrics: AppMetrics
    let identifier: String
    let onChange: ([TodoNoteRun]) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: metrics.tinySpacing) {
            Text(strings.taskNote)
                .font(.system(size: metrics.captionSize))
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)

            NativeTaskNoteEditor(
                note: note,
                strings: strings,
                fontSize: metrics.bodySize,
                identifier: identifier,
                onChange: onChange
            )
            .frame(height: metrics.rowHeight * 2)
            .overlay {
                RoundedRectangle(cornerRadius: 5)
                    .strokeBorder(Color.secondary.opacity(0.25))
                    .allowsHitTesting(false)
            }
        }
        .padding(.leading, metrics.spaciousSpacing + metrics.compactSpacing)
        .padding(.bottom, metrics.compactSpacing)
    }
}

private struct NativeTaskNoteEditor: NSViewRepresentable {
    let note: [TodoNoteRun]?
    let strings: AppStrings
    let fontSize: CGFloat
    let identifier: String
    let onChange: ([TodoNoteRun]) -> Void

    func makeNSView(context: Context) -> NSScrollView {
        let scrollView = NSScrollView()
        scrollView.hasVerticalScroller = true
        scrollView.drawsBackground = false
        let editor = NoteTextView()
        editor.delegate = context.coordinator
        editor.isRichText = true
        editor.importsGraphics = false
        editor.allowsImageEditing = false
        editor.usesFontPanel = false
        editor.allowsUndo = true
        editor.isAutomaticTextCompletionEnabled = false
        editor.isAutomaticLinkDetectionEnabled = false
        editor.textContainerInset = NSSize(width: 4, height: 6)
        editor.isVerticallyResizable = true
        editor.autoresizingMask = [.width]
        editor.frame.size = scrollView.contentSize
        editor.textContainer?.widthTracksTextView = true
        scrollView.documentView = editor
        editor.setAccessibilityIdentifier(identifier)
        return scrollView
    }

    func updateNSView(_ scrollView: NSScrollView, context: Context) {
        guard let editor = scrollView.documentView as? NoteTextView else { return }
        editor.strings = strings
        editor.setAccessibilityLabel(strings.taskNote)
        context.coordinator.onChange = onChange
        editor.update(note: note ?? [], fontSize: fontSize)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    @MainActor
    final class Coordinator: NSObject, NSTextViewDelegate {
        var onChange: (([TodoNoteRun]) -> Void)?
        private let history = UndoManager()

        func undoManager(for view: NSTextView) -> UndoManager? {
            history
        }

        func textDidChange(_ notification: Notification) {
            guard let editor = notification.object as? NoteTextView,
                let note = editor.committedNote()
            else { return }
            onChange?(note)
        }
    }
}

private final class NoteTextView: NSTextView {
    // AppKit can substitute an emoji font that has no bold trait.
    private static let noteBoldAttribute = NSAttributedString.Key("TopToDo.NoteBold")

    var strings = AppStrings(language: .english) {
        didSet {
            if oldValue.addNote != strings.addNote { needsDisplay = true }
        }
    }
    private var displayedNote: [TodoNoteRun] = []
    private var noteFontSize: CGFloat = 0

    func update(note: [TodoNoteRun], fontSize: CGFloat) {
        guard !hasMarkedText(), note != displayedNote || fontSize != noteFontSize else { return }
        let selection = selectedRange()
        displayedNote = note
        noteFontSize = fontSize

        let content = NSMutableAttributedString()
        for run in note {
            content.append(NSAttributedString(string: run.text, attributes: attributes(for: run.style)))
        }
        textStorage?.setAttributedString(content)
        if NSMaxRange(selection) <= content.length {
            setSelectedRange(selection)
        }
        if content.length == 0 {
            typingAttributes = attributes(for: TodoNoteStyle())
        }
        needsDisplay = true
    }

    func committedNote() -> [TodoNoteRun]? {
        needsDisplay = true
        guard !hasMarkedText(), let textStorage else { return nil }
        let text = textStorage.string as NSString
        var note: [TodoNoteRun] = []
        textStorage.enumerateAttributes(in: NSRange(location: 0, length: text.length)) { attributes, range, _ in
            let currentStyle = style(from: attributes)
            let segment = text.substring(with: range)
            if let last = note.last, last.style == currentStyle {
                note[note.count - 1] = TodoNoteRun(text: last.text + segment, style: currentStyle)
            } else {
                note.append(TodoNoteRun(text: segment, style: currentStyle))
            }
        }
        guard displayedNote != note else { return nil }
        displayedNote = note
        if note.isEmpty {
            typingAttributes = attributes(for: TodoNoteStyle())
        }
        return note
    }

    override func unmarkText() {
        let wasComposing = hasMarkedText()
        super.unmarkText()
        if wasComposing { didChangeText() }
    }

    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)
        if string.isEmpty, noteFontSize > 0 {
            let origin = textContainerOrigin
            (strings.addNote as NSString).draw(
                at: NSPoint(x: origin.x + (textContainer?.lineFragmentPadding ?? 0), y: origin.y),
                withAttributes: [.font: NSFont.systemFont(ofSize: noteFontSize), .foregroundColor: NSColor.placeholderTextColor]
            )
        }
    }

    override func paste(_ sender: Any?) {
        pasteAsPlainText(sender)
    }

    override func menu(for event: NSEvent) -> NSMenu? {
        let selection = selectedRange()
        let menu = super.menu(for: event) ?? NSMenu()
        if selection.length > 0 {
            setSelectedRange(selection)
        }

        let colors = NSMenu()
        for color in [TodoNoteColor.standard, .red, .blue, .gray] {
            let item = NSMenuItem(title: strings.noteColorName(color), action: #selector(changeNoteColor(_:)), keyEquivalent: "")
            item.target = self
            item.representedObject = color
            colors.addItem(item)
        }
        let colorItem = NSMenuItem(title: strings.noteColor, action: nil, keyEquivalent: "")
        colorItem.submenu = colors
        menu.addItem(.separator())
        menu.addItem(colorItem)
        for (index, title) in [strings.noteBold, strings.noteItalic, strings.noteStrikethrough].enumerated() {
            let item = NSMenuItem(title: title, action: #selector(toggleNoteStyle(_:)), keyEquivalent: "")
            item.target = self
            item.tag = index
            menu.addItem(item)
        }
        return menu
    }

    override func validateMenuItem(_ menuItem: NSMenuItem) -> Bool {
        switch menuItem.action {
        case #selector(changeNoteColor(_:)):
            guard let color = menuItem.representedObject as? TodoNoteColor else { return false }
            menuItem.state = selectionHasStyle { $0.color == color } ? .on : .off
            return selectedRange().length > 0
        case #selector(toggleNoteStyle(_:)):
            let trait = noteTraits[menuItem.tag]
            menuItem.state = selectionHasStyle { $0[keyPath: trait] } ? .on : .off
            return selectedRange().length > 0
        default:
            return super.validateMenuItem(menuItem)
        }
    }

    private var noteTraits: [WritableKeyPath<TodoNoteStyle, Bool>] {
        [\.bold, \.italic, \.strikethrough]
    }

    @objc private func changeNoteColor(_ sender: NSMenuItem) {
        guard let color = sender.representedObject as? TodoNoteColor else { return }
        changeSelection { $0.color = color }
    }

    @objc private func toggleNoteStyle(_ sender: NSMenuItem) {
        let trait = noteTraits[sender.tag]
        let enabled = !selectionHasStyle { $0[keyPath: trait] }
        changeSelection { $0[keyPath: trait] = enabled }
    }

    private func selectionHasStyle(_ matches: (TodoNoteStyle) -> Bool) -> Bool {
        let range = selectedRange()
        guard range.length > 0, let textStorage else { return false }
        var allMatch = true
        textStorage.enumerateAttributes(in: range) { attributes, _, stop in
            if !matches(style(from: attributes)) {
                allMatch = false
                stop.pointee = true
            }
        }
        return allMatch
    }

    private func changeSelection(_ update: (inout TodoNoteStyle) -> Void) {
        let range = selectedRange()
        guard range.length > 0, let textStorage else { return }
        let original = textStorage.attributedSubstring(from: range)
        let formatted = NSMutableAttributedString(attributedString: original)
        original.enumerateAttributes(in: NSRange(location: 0, length: original.length)) { attributes, segment, _ in
            var updatedStyle = style(from: attributes)
            update(&updatedStyle)
            formatted.setAttributes(self.attributes(for: updatedStyle), range: segment)
        }
        replaceFormatting(in: range, with: formatted)
    }

    private func replaceFormatting(in range: NSRange, with replacement: NSAttributedString) {
        guard let textStorage, NSMaxRange(range) <= textStorage.length else { return }
        let previous = textStorage.attributedSubstring(from: range)
        guard previous != replacement else { return }

        breakUndoCoalescing()
        undoManager?.registerUndo(withTarget: self) { editor in
            MainActor.assumeIsolated {
                editor.replaceFormatting(in: range, with: previous)
            }
        }
        textStorage.replaceCharacters(in: range, with: replacement)
        setSelectedRange(range)
        didChangeText()
    }

    private func style(from attributes: [NSAttributedString.Key: Any]) -> TodoNoteStyle {
        let color = attributes[.foregroundColor] as? NSColor
        let font = attributes[.font] as? NSFont
        return TodoNoteStyle(
            color: [TodoNoteColor.red, .blue, .gray].first { $0.displayColor == color } ?? .standard,
            bold: (attributes[Self.noteBoldAttribute] as? NSNumber)?.boolValue
                ?? font.map { NSFontManager.shared.traits(of: $0).contains(.boldFontMask) } ?? false,
            italic: ((attributes[.obliqueness] as? NSNumber)?.doubleValue ?? 0) != 0,
            strikethrough: ((attributes[.strikethroughStyle] as? NSNumber)?.intValue ?? 0) != 0
        )
    }

    private func attributes(for style: TodoNoteStyle) -> [NSAttributedString.Key: Any] {
        [
            .foregroundColor: style.color.displayColor,
            .font: NSFont.systemFont(ofSize: noteFontSize, weight: style.bold ? .bold : .regular),
            Self.noteBoldAttribute: NSNumber(value: style.bold),
            .obliqueness: style.italic ? 0.22 : 0,
            .strikethroughStyle: style.strikethrough ? NSUnderlineStyle.single.rawValue : 0,
        ]
    }
}

private extension TodoNoteColor {
    var displayColor: NSColor {
        switch self {
        case .standard: .textColor
        case .red: .systemRed
        case .blue: .systemBlue
        case .gray: .secondaryLabelColor
        }
    }
}
