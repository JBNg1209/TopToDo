import SwiftUI

/// End editing before the original click reaches a button, another field, or the background.
struct EditingFocus: NSViewRepresentable {
    let draftFocused: Bool

    func makeNSView(context: Context) -> ObserverView { ObserverView() }
    func updateNSView(_ view: ObserverView, context: Context) {
        view.draftFocused = draftFocused
    }

    final class ObserverView: NSView {
        var draftFocused = false
        private var monitor: Any?

        override func viewWillMove(toWindow newWindow: NSWindow?) {
            super.viewWillMove(toWindow: newWindow)
            if let monitor {
                NSEvent.removeMonitor(monitor)
                self.monitor = nil
            }
            guard let newWindow else { return }
            monitor = NSEvent.addLocalMonitorForEvents(matching: .leftMouseDown) { [weak self, weak newWindow] event in
                guard let window = newWindow, event.window === window,
                    let editor = window.firstResponder as? NSTextView,
                    let content = window.contentView,
                    content.bounds.contains(content.convert(event.locationInWindow, from: nil))
                else { return event }

                // Keep the draft focused through mouse-up so the clear button can run.
                if let self, self.draftFocused, self.bounds.contains(self.convert(event.locationInWindow, from: nil)) {
                    return event
                }
                let field = editor.delegate as? NSTextField
                let region: NSView = editor.isFieldEditor ? (field ?? editor) : (editor.enclosingScrollView ?? editor)
                if !region.bounds.intersection(region.visibleRect).contains(region.convert(event.locationInWindow, from: nil)) {
                    window.makeFirstResponder(nil)
                }
                return event
            }
        }
    }
}
