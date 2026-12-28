import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormatRun: Hashable, Sendable, JSON.Coded {
        public var format: Google.Sheets.TextFormat?
        @Named("startIndex")
        public var startIndex: Int32?

        public init(format: Google.Sheets.TextFormat? = nil, startIndex: Int32? = nil) {
            self.format = format
            self.startIndex = startIndex
        }
    }
}
