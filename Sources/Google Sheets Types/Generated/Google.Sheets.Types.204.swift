import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicChartSpec: Hashable, Sendable, JSON.Coded {
        public var axis: [Google.Sheets.BasicChartAxis]?
        @Named("chartType")
        public var chartType: Google.Sheets.BasicChartSpec.ChartType?
        @Named("compareMode")
        public var compareMode: Google.Sheets.BasicChartSpec.CompareMode?
        public var domains: [Google.Sheets.BasicChartDomain]?
        @Named("headerCount")
        public var headerCount: Int32?
        @Named("interpolateNulls")
        public var interpolateNulls: Bool?
        @Named("legendPosition")
        public var legendPosition: Google.Sheets.BasicChartSpec.LegendPosition?
        @Named("lineSmoothing")
        public var lineSmoothing: Bool?
        public var series: [Google.Sheets.BasicChartSeries]?
        @Named("stackedType")
        public var stackedType: Google.Sheets.BasicChartSpec.StackedType?
        @Named("threeDimensional")
        public var threeDimensional: Bool?
        @Named("totalDataLabel")
        public var totalDataLabel: Google.Sheets.DataLabel?

        public init(
            axis: [Google.Sheets.BasicChartAxis]? = nil,
            chartType: Google.Sheets.BasicChartSpec.ChartType? = nil,
            compareMode: Google.Sheets.BasicChartSpec.CompareMode? = nil,
            domains: [Google.Sheets.BasicChartDomain]? = nil,
            headerCount: Int32? = nil,
            interpolateNulls: Bool? = nil,
            legendPosition: Google.Sheets.BasicChartSpec.LegendPosition? = nil,
            lineSmoothing: Bool? = nil,
            series: [Google.Sheets.BasicChartSeries]? = nil,
            stackedType: Google.Sheets.BasicChartSpec.StackedType? = nil,
            threeDimensional: Bool? = nil,
            totalDataLabel: Google.Sheets.DataLabel? = nil
        ) {
            self.axis = axis
            self.chartType = chartType
            self.compareMode = compareMode
            self.domains = domains
            self.headerCount = headerCount
            self.interpolateNulls = interpolateNulls
            self.legendPosition = legendPosition
            self.lineSmoothing = lineSmoothing
            self.series = series
            self.stackedType = stackedType
            self.threeDimensional = threeDimensional
            self.totalDataLabel = totalDataLabel
        }
    }
}

extension Google.Sheets.BasicChartSpec.ChartType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC_CHART_TYPE_UNSPECIFIED": .basicChartTypeUnspecified
            case "BAR": .bar
            case "LINE": .line
            case "AREA": .area
            case "COLUMN": .column
            case "SCATTER": .scatter
            case "COMBO": .combo
            case "STEPPED_AREA": .steppedArea
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicChartTypeUnspecified: "BASIC_CHART_TYPE_UNSPECIFIED"
        case .bar: "BAR"
        case .line: "LINE"
        case .area: "AREA"
        case .column: "COLUMN"
        case .scatter: "SCATTER"
        case .combo: "COMBO"
        case .steppedArea: "STEPPED_AREA"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.BasicChartSpec.CompareMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC_CHART_COMPARE_MODE_UNSPECIFIED": .basicChartCompareModeUnspecified
            case "DATUM": .datum
            case "CATEGORY": .category
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicChartCompareModeUnspecified: "BASIC_CHART_COMPARE_MODE_UNSPECIFIED"
        case .datum: "DATUM"
        case .category: "CATEGORY"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.BasicChartSpec.LegendPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC_CHART_LEGEND_POSITION_UNSPECIFIED": .basicChartLegendPositionUnspecified
            case "BOTTOM_LEGEND": .bottomLegend
            case "LEFT_LEGEND": .leftLegend
            case "RIGHT_LEGEND": .rightLegend
            case "TOP_LEGEND": .topLegend
            case "NO_LEGEND": .noLegend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicChartLegendPositionUnspecified: "BASIC_CHART_LEGEND_POSITION_UNSPECIFIED"
        case .bottomLegend: "BOTTOM_LEGEND"
        case .leftLegend: "LEFT_LEGEND"
        case .rightLegend: "RIGHT_LEGEND"
        case .topLegend: "TOP_LEGEND"
        case .noLegend: "NO_LEGEND"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.BasicChartSpec.StackedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC_CHART_STACKED_TYPE_UNSPECIFIED": .basicChartStackedTypeUnspecified
            case "NOT_STACKED": .notStacked
            case "STACKED": .stacked
            case "PERCENT_STACKED": .percentStacked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicChartStackedTypeUnspecified: "BASIC_CHART_STACKED_TYPE_UNSPECIFIED"
        case .notStacked: "NOT_STACKED"
        case .stacked: "STACKED"
        case .percentStacked: "PERCENT_STACKED"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.BasicChartSpec {
    public enum ChartType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicChartTypeUnspecified
        case bar
        case line
        case area
        case column
        case scatter
        case combo
        case steppedArea
        case other(String)
    }
}

extension Google.Sheets.BasicChartSpec {
    public enum CompareMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicChartCompareModeUnspecified
        case datum
        case category
        case other(String)
    }
}

extension Google.Sheets.BasicChartSpec {
    public enum LegendPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicChartLegendPositionUnspecified
        case bottomLegend
        case leftLegend
        case rightLegend
        case topLegend
        case noLegend
        case other(String)
    }
}

extension Google.Sheets.BasicChartSpec {
    public enum StackedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicChartStackedTypeUnspecified
        case notStacked
        case stacked
        case percentStacked
        case other(String)
    }
}
