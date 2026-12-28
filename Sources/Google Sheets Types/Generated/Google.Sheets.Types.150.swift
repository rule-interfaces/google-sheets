public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChartResponse: Hashable, Sendable, JSON.Coded {
        public var chart: Google.Sheets.EmbeddedChart?

        public init(chart: Google.Sheets.EmbeddedChart? = nil) {
            self.chart = chart
        }
    }
}
