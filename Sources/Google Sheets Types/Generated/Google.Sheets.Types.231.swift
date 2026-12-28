public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicChartDomain: Hashable, Sendable, JSON.Coded {
        public var domain: Google.Sheets.ChartData?
        public var reversed: Bool?

        public init(domain: Google.Sheets.ChartData? = nil, reversed: Bool? = nil) {
            self.domain = domain
            self.reversed = reversed
        }
    }
}
