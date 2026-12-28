public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CandlestickChartSpec: Hashable, Sendable, JSON.Coded {
        public var data: [Google.Sheets.CandlestickData]?
        public var domain: Google.Sheets.CandlestickDomain?

        public init(data: [Google.Sheets.CandlestickData]? = nil, domain: Google.Sheets.CandlestickDomain? = nil) {
            self.data = data
            self.domain = domain
        }
    }
}
