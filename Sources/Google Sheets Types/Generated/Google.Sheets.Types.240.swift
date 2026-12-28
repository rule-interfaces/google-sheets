import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyValueFormat: Hashable, Sendable, JSON.Coded {
        public var position: Google.Sheets.TextPosition?
        @Named("textFormat")
        public var textFormat: Google.Sheets.TextFormat?

        public init(position: Google.Sheets.TextPosition? = nil, textFormat: Google.Sheets.TextFormat? = nil) {
            self.position = position
            self.textFormat = textFormat
        }
    }
}
