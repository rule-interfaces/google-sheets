import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CandlestickData: Hashable, Sendable, JSON.Coded {
        @Named("closeSeries")
        public var closeSeries: Google.Sheets.CandlestickSeries?
        @Named("highSeries")
        public var highSeries: Google.Sheets.CandlestickSeries?
        @Named("lowSeries")
        public var lowSeries: Google.Sheets.CandlestickSeries?
        @Named("openSeries")
        public var openSeries: Google.Sheets.CandlestickSeries?

        public init(
            closeSeries: Google.Sheets.CandlestickSeries? = nil,
            highSeries: Google.Sheets.CandlestickSeries? = nil,
            lowSeries: Google.Sheets.CandlestickSeries? = nil,
            openSeries: Google.Sheets.CandlestickSeries? = nil
        ) {
            self.closeSeries = closeSeries
            self.highSeries = highSeries
            self.lowSeries = lowSeries
            self.openSeries = openSeries
        }
    }
}
