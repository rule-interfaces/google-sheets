import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbeddedObjectBorder: Hashable, Sendable, JSON.Coded {
        public var color: Google.Sheets.Color?
        @Named("colorStyle")
        public var colorStyle: Google.Sheets.ColorStyle?

        public init(color: Google.Sheets.Color? = nil, colorStyle: Google.Sheets.ColorStyle? = nil) {
            self.color = color
            self.colorStyle = colorStyle
        }
    }
}
