import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaterfallChartSeries: Hashable, Sendable, JSON.Coded {
        @Named("customSubtotals")
        public var customSubtotals: [Google.Sheets.WaterfallChartCustomSubtotal]?
        public var data: Google.Sheets.ChartData?
        @Named("dataLabel")
        public var dataLabel: Google.Sheets.DataLabel?
        @Named("hideTrailingSubtotal")
        public var hideTrailingSubtotal: Bool?
        @Named("negativeColumnsStyle")
        public var negativeColumnsStyle: Google.Sheets.WaterfallChartColumnStyle?
        @Named("positiveColumnsStyle")
        public var positiveColumnsStyle: Google.Sheets.WaterfallChartColumnStyle?
        @Named("subtotalColumnsStyle")
        public var subtotalColumnsStyle: Google.Sheets.WaterfallChartColumnStyle?

        @inline(never)
        public init(
            customSubtotals: [Google.Sheets.WaterfallChartCustomSubtotal]? = nil,
            data: Google.Sheets.ChartData? = nil,
            dataLabel: Google.Sheets.DataLabel? = nil,
            hideTrailingSubtotal: Bool? = nil,
            negativeColumnsStyle: Google.Sheets.WaterfallChartColumnStyle? = nil,
            positiveColumnsStyle: Google.Sheets.WaterfallChartColumnStyle? = nil,
            subtotalColumnsStyle: Google.Sheets.WaterfallChartColumnStyle? = nil
        ) {
            self.customSubtotals = customSubtotals
            self.data = data
            self.dataLabel = dataLabel
            self.hideTrailingSubtotal = hideTrailingSubtotal
            self.negativeColumnsStyle = negativeColumnsStyle
            self.positiveColumnsStyle = positiveColumnsStyle
            self.subtotalColumnsStyle = subtotalColumnsStyle
        }
    }
}
