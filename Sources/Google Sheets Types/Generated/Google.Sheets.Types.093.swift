import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateChartSpecRequest: Hashable, Sendable, JSON.Coded {
        @Named("chartId")
        public var chartId: Int32?
        public var spec: Google.Sheets.Indirect<Google.Sheets.ChartSpec>?

        public init(chartId: Int32? = nil, spec: Google.Sheets.Indirect<Google.Sheets.ChartSpec>? = nil) {
            self.chartId = chartId
            self.spec = spec
        }
    }
}
