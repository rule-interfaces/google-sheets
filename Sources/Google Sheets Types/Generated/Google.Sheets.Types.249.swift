import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PivotGroupRule: Hashable, Sendable, JSON.Coded {
        @Named("dateTimeRule")
        public var dateTimeRule: Google.Sheets.DateTimeRule?
        @Named("histogramRule")
        public var histogramRule: Google.Sheets.HistogramRule?
        @Named("manualRule")
        public var manualRule: Google.Sheets.ManualRule?

        public init(dateTimeRule: Google.Sheets.DateTimeRule? = nil, histogramRule: Google.Sheets.HistogramRule? = nil, manualRule: Google.Sheets.ManualRule? = nil) {
            self.dateTimeRule = dateTimeRule
            self.histogramRule = histogramRule
            self.manualRule = manualRule
        }
    }
}
