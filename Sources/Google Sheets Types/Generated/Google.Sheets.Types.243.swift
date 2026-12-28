public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaterfallChartDomain: Hashable, Sendable, JSON.Coded {
        public var data: Google.Sheets.ChartData?
        public var reversed: Bool?

        public init(data: Google.Sheets.ChartData? = nil, reversed: Bool? = nil) {
            self.data = data
            self.reversed = reversed
        }
    }
}
