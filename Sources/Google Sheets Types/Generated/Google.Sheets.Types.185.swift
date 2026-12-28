import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormat: Hashable, Sendable, JSON.Coded {
        public var bold: Bool?
        @Named("fontFamily")
        public var fontFamily: String?
        @Named("fontSize")
        public var fontSize: Int32?
        @Named("foregroundColor")
        public var foregroundColor: Google.Sheets.Color?
        @Named("foregroundColorStyle")
        public var foregroundColorStyle: Google.Sheets.ColorStyle?
        public var italic: Bool?
        public var link: Google.Sheets.Link?
        public var strikethrough: Bool?
        public var underline: Bool?

        public init(
            bold: Bool? = nil,
            fontFamily: String? = nil,
            fontSize: Int32? = nil,
            foregroundColor: Google.Sheets.Color? = nil,
            foregroundColorStyle: Google.Sheets.ColorStyle? = nil,
            italic: Bool? = nil,
            link: Google.Sheets.Link? = nil,
            strikethrough: Bool? = nil,
            underline: Bool? = nil
        ) {
            self.bold = bold
            self.fontFamily = fontFamily
            self.fontSize = fontSize
            self.foregroundColor = foregroundColor
            self.foregroundColorStyle = foregroundColorStyle
            self.italic = italic
            self.link = link
            self.strikethrough = strikethrough
            self.underline = underline
        }
    }
}
