import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChartSpec: Hashable, Sendable, JSON.Coded {
        @Named("altText")
        public var altText: String?
        @Named("backgroundColor")
        public var backgroundColor: Google.Sheets.Color?
        @Named("backgroundColorStyle")
        public var backgroundColorStyle: Google.Sheets.ColorStyle?
        @Named("basicChart")
        public var basicChart: Google.Sheets.BasicChartSpec?
        @Named("bubbleChart")
        public var bubbleChart: Google.Sheets.BubbleChartSpec?
        @Named("candlestickChart")
        public var candlestickChart: Google.Sheets.CandlestickChartSpec?
        @Named("dataSourceChartProperties")
        public var dataSourceChartProperties: Google.Sheets.DataSourceChartProperties?
        @Named("filterSpecs")
        public var filterSpecs: [Google.Sheets.FilterSpec]?
        @Named("fontName")
        public var fontName: String?
        @Named("hiddenDimensionStrategy")
        public var hiddenDimensionStrategy: Google.Sheets.ChartSpec.HiddenDimensionStrategy?
        @Named("histogramChart")
        public var histogramChart: Google.Sheets.HistogramChartSpec?
        public var maximized: Bool?
        @Named("orgChart")
        public var orgChart: Google.Sheets.OrgChartSpec?
        @Named("pieChart")
        public var pieChart: Google.Sheets.PieChartSpec?
        @Named("scorecardChart")
        public var scorecardChart: Google.Sheets.ScorecardChartSpec?
        @Named("sortSpecs")
        public var sortSpecs: [Google.Sheets.SortSpec]?
        public var subtitle: String?
        @Named("subtitleTextFormat")
        public var subtitleTextFormat: Google.Sheets.TextFormat?
        @Named("subtitleTextPosition")
        public var subtitleTextPosition: Google.Sheets.TextPosition?
        public var title: String?
        @Named("titleTextFormat")
        public var titleTextFormat: Google.Sheets.TextFormat?
        @Named("titleTextPosition")
        public var titleTextPosition: Google.Sheets.TextPosition?
        @Named("treemapChart")
        public var treemapChart: Google.Sheets.TreemapChartSpec?
        @Named("waterfallChart")
        public var waterfallChart: Google.Sheets.WaterfallChartSpec?

        @inline(never)
        public init(
            altText: String? = nil,
            backgroundColor: Google.Sheets.Color? = nil,
            backgroundColorStyle: Google.Sheets.ColorStyle? = nil,
            basicChart: Google.Sheets.BasicChartSpec? = nil,
            bubbleChart: Google.Sheets.BubbleChartSpec? = nil,
            candlestickChart: Google.Sheets.CandlestickChartSpec? = nil,
            dataSourceChartProperties: Google.Sheets.DataSourceChartProperties? = nil,
            filterSpecs: [Google.Sheets.FilterSpec]? = nil,
            fontName: String? = nil,
            hiddenDimensionStrategy: Google.Sheets.ChartSpec.HiddenDimensionStrategy? = nil,
            histogramChart: Google.Sheets.HistogramChartSpec? = nil,
            maximized: Bool? = nil,
            orgChart: Google.Sheets.OrgChartSpec? = nil,
            pieChart: Google.Sheets.PieChartSpec? = nil,
            scorecardChart: Google.Sheets.ScorecardChartSpec? = nil,
            sortSpecs: [Google.Sheets.SortSpec]? = nil,
            subtitle: String? = nil,
            subtitleTextFormat: Google.Sheets.TextFormat? = nil,
            subtitleTextPosition: Google.Sheets.TextPosition? = nil,
            title: String? = nil,
            titleTextFormat: Google.Sheets.TextFormat? = nil,
            titleTextPosition: Google.Sheets.TextPosition? = nil,
            treemapChart: Google.Sheets.TreemapChartSpec? = nil,
            waterfallChart: Google.Sheets.WaterfallChartSpec? = nil
        ) {
            self.altText = altText
            self.backgroundColor = backgroundColor
            self.backgroundColorStyle = backgroundColorStyle
            self.basicChart = basicChart
            self.bubbleChart = bubbleChart
            self.candlestickChart = candlestickChart
            self.dataSourceChartProperties = dataSourceChartProperties
            self.filterSpecs = filterSpecs
            self.fontName = fontName
            self.hiddenDimensionStrategy = hiddenDimensionStrategy
            self.histogramChart = histogramChart
            self.maximized = maximized
            self.orgChart = orgChart
            self.pieChart = pieChart
            self.scorecardChart = scorecardChart
            self.sortSpecs = sortSpecs
            self.subtitle = subtitle
            self.subtitleTextFormat = subtitleTextFormat
            self.subtitleTextPosition = subtitleTextPosition
            self.title = title
            self.titleTextFormat = titleTextFormat
            self.titleTextPosition = titleTextPosition
            self.treemapChart = treemapChart
            self.waterfallChart = waterfallChart
        }
    }
}

extension Google.Sheets.ChartSpec.HiddenDimensionStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHART_HIDDEN_DIMENSION_STRATEGY_UNSPECIFIED": .chartHiddenDimensionStrategyUnspecified
            case "SKIP_HIDDEN_ROWS_AND_COLUMNS": .skipHiddenRowsAndColumns
            case "SKIP_HIDDEN_ROWS": .skipHiddenRows
            case "SKIP_HIDDEN_COLUMNS": .skipHiddenColumns
            case "SHOW_ALL": .showAll
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chartHiddenDimensionStrategyUnspecified: "CHART_HIDDEN_DIMENSION_STRATEGY_UNSPECIFIED"
        case .skipHiddenRowsAndColumns: "SKIP_HIDDEN_ROWS_AND_COLUMNS"
        case .skipHiddenRows: "SKIP_HIDDEN_ROWS"
        case .skipHiddenColumns: "SKIP_HIDDEN_COLUMNS"
        case .showAll: "SHOW_ALL"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.ChartSpec {
    public enum HiddenDimensionStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chartHiddenDimensionStrategyUnspecified
        case skipHiddenRowsAndColumns
        case skipHiddenRows
        case skipHiddenColumns
        case showAll
        case other(String)
    }
}
