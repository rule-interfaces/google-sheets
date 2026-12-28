import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChartGroupRule: Hashable, Sendable, JSON.Coded {
        @Named("dateTimeRule")
        public var dateTimeRule: Google.Sheets.ChartDateTimeRule?
        @Named("histogramRule")
        public var histogramRule: Google.Sheets.ChartHistogramRule?

        public init(dateTimeRule: Google.Sheets.ChartDateTimeRule? = nil, histogramRule: Google.Sheets.ChartHistogramRule? = nil) {
            self.dateTimeRule = dateTimeRule
            self.histogramRule = histogramRule
        }
    }
}
