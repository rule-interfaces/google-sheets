import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbeddedChart: Hashable, Sendable, JSON.Coded {
        public var border: Google.Sheets.EmbeddedObjectBorder?
        @Named("chartId")
        public var chartId: Int32?
        public var position: Google.Sheets.EmbeddedObjectPosition?
        public var spec: Google.Sheets.Indirect<Google.Sheets.ChartSpec>?

        public init(
            border: Google.Sheets.EmbeddedObjectBorder? = nil,
            chartId: Int32? = nil,
            position: Google.Sheets.EmbeddedObjectPosition? = nil,
            spec: Google.Sheets.Indirect<Google.Sheets.ChartSpec>? = nil
        ) {
            self.border = border
            self.chartId = chartId
            self.position = position
            self.spec = spec
        }
    }
}
