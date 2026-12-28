public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CandlestickSeries: Hashable, Sendable, JSON.Coded {
        public var data: Google.Sheets.ChartData?

        public init(data: Google.Sheets.ChartData? = nil) {
            self.data = data
        }
    }
}
