public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistogramRule: Hashable, Sendable, JSON.Coded {
        public var end: Double?
        public var interval: Double?
        public var start: Double?

        public init(end: Double? = nil, interval: Double? = nil, start: Double? = nil) {
            self.end = end
            self.interval = interval
            self.start = start
        }
    }
}
