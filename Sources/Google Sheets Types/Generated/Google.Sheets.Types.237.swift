import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistogramSeries: Hashable, Sendable, JSON.Coded {
        @Named("barColor")
        public var barColor: Google.Sheets.Color?
        @Named("barColorStyle")
        public var barColorStyle: Google.Sheets.ColorStyle?
        public var data: Google.Sheets.ChartData?

        public init(barColor: Google.Sheets.Color? = nil, barColorStyle: Google.Sheets.ColorStyle? = nil, data: Google.Sheets.ChartData? = nil) {
            self.barColor = barColor
            self.barColorStyle = barColorStyle
            self.data = data
        }
    }
}
