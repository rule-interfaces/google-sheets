import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicChartSeries: Hashable, Sendable, JSON.Coded {
        public var color: Google.Sheets.Color?
        @Named("colorStyle")
        public var colorStyle: Google.Sheets.ColorStyle?
        @Named("dataLabel")
        public var dataLabel: Google.Sheets.DataLabel?
        @Named("lineStyle")
        public var lineStyle: Google.Sheets.LineStyle?
        @Named("pointStyle")
        public var pointStyle: Google.Sheets.PointStyle?
        public var series: Google.Sheets.ChartData?
        @Named("styleOverrides")
        public var styleOverrides: [Google.Sheets.BasicSeriesDataPointStyleOverride]?
        @Named("targetAxis")
        public var targetAxis: Google.Sheets.BasicChartSeries.TargetAxis?
        public var type: Google.Sheets.BasicChartSeries.TypeValue?

        public init(
            color: Google.Sheets.Color? = nil,
            colorStyle: Google.Sheets.ColorStyle? = nil,
            dataLabel: Google.Sheets.DataLabel? = nil,
            lineStyle: Google.Sheets.LineStyle? = nil,
            pointStyle: Google.Sheets.PointStyle? = nil,
            series: Google.Sheets.ChartData? = nil,
            styleOverrides: [Google.Sheets.BasicSeriesDataPointStyleOverride]? = nil,
            targetAxis: Google.Sheets.BasicChartSeries.TargetAxis? = nil,
            type: Google.Sheets.BasicChartSeries.TypeValue? = nil
        ) {
            self.color = color
            self.colorStyle = colorStyle
            self.dataLabel = dataLabel
            self.lineStyle = lineStyle
            self.pointStyle = pointStyle
            self.series = series
            self.styleOverrides = styleOverrides
            self.targetAxis = targetAxis
            self.type = type
        }
    }
}

extension Google.Sheets.BasicChartSeries.TargetAxis {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASIC_CHART_AXIS_POSITION_UNSPECIFIED": .basicChartAxisPositionUnspecified
            case "BOTTOM_AXIS": .bottomAxis
            case "LEFT_AXIS": .leftAxis
            case "RIGHT_AXIS": .rightAxis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .basicChartAxisPositionUnspecified: "BASIC_CHART_AXIS_POSITION_UNSPECIFIED"
        case .bottomAxis: "BOTTOM_AXIS"
        case .leftAxis: "LEFT_AXIS"
        case .rightAxis: "RIGHT_AXIS"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.BasicChartSeries.TypeValue {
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

extension Google.Sheets.BasicChartSeries {
    public enum TargetAxis: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicChartAxisPositionUnspecified
        case bottomAxis
        case leftAxis
        case rightAxis
        case other(String)
    }
}

extension Google.Sheets.BasicChartSeries {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
