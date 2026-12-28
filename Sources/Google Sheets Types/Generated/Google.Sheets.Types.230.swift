import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicChartAxis: Hashable, Sendable, JSON.Coded {
        public var format: Google.Sheets.TextFormat?
        public var position: Google.Sheets.BasicChartAxis.Position?
        public var title: String?
        @Named("titleTextPosition")
        public var titleTextPosition: Google.Sheets.TextPosition?
        @Named("viewWindowOptions")
        public var viewWindowOptions: Google.Sheets.ChartAxisViewWindowOptions?

        public init(
            format: Google.Sheets.TextFormat? = nil,
            position: Google.Sheets.BasicChartAxis.Position? = nil,
            title: String? = nil,
            titleTextPosition: Google.Sheets.TextPosition? = nil,
            viewWindowOptions: Google.Sheets.ChartAxisViewWindowOptions? = nil
        ) {
            self.format = format
            self.position = position
            self.title = title
            self.titleTextPosition = titleTextPosition
            self.viewWindowOptions = viewWindowOptions
        }
    }
}

extension Google.Sheets.BasicChartAxis.Position {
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

extension Google.Sheets.BasicChartAxis {
    public enum Position: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case basicChartAxisPositionUnspecified
        case bottomAxis
        case leftAxis
        case rightAxis
        case other(String)
    }
}
