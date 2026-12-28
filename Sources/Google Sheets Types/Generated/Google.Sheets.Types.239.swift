public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChartCustomNumberFormatOptions: Hashable, Sendable, JSON.Coded {
        public var prefix: String?
        public var suffix: String?

        public init(prefix: String? = nil, suffix: String? = nil) {
            self.prefix = prefix
            self.suffix = suffix
        }
    }
}
