public enum NoteLineSpacing: String, CaseIterable, Sendable {
    case single = "1"
    case relaxed = "1.2"
    case oneAndHalf = "1.5"
}

public enum TodoNoteColor: String, Codable, Sendable {
    case standard, red, blue, gray
}

public struct TodoNoteStyle: Codable, Equatable, Sendable {
    public var color: TodoNoteColor
    public var bold: Bool
    public var italic: Bool
    public var strikethrough: Bool

    public init(color: TodoNoteColor = .standard, bold: Bool = false, italic: Bool = false, strikethrough: Bool = false) {
        self.color = color
        self.bold = bold
        self.italic = italic
        self.strikethrough = strikethrough
    }
}

public struct TodoNoteRun: Codable, Equatable, Sendable {
    public let text: String
    public let style: TodoNoteStyle

    public init(text: String, style: TodoNoteStyle = TodoNoteStyle()) {
        self.text = text
        self.style = style
    }
}
