import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PieChartSpec: Hashable, Sendable, JSON.Coded {
        public var domain: Google.Sheets.ChartData?
        @Named("legendPosition")
        public var legendPosition: Google.Sheets.PieChartSpec.LegendPosition?
        @Named("pieHole")
        public var pieHole: Google.ProtocolBuffers.Floating?
        public var series: Google.Sheets.ChartData?
        @Named("threeDimensional")
        public var threeDimensional: Bool?

        public init(
            domain: Google.Sheets.ChartData? = nil,
            legendPosition: Google.Sheets.PieChartSpec.LegendPosition? = nil,
            pieHole: Google.ProtocolBuffers.Floating? = nil,
            series: Google.Sheets.ChartData? = nil,
            threeDimensional: Bool? = nil
        ) {
            self.domain = domain
            self.legendPosition = legendPosition
            self.pieHole = pieHole
            self.series = series
            self.threeDimensional = threeDimensional
        }
    }
}

extension Google.Sheets.PieChartSpec.LegendPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PIE_CHART_LEGEND_POSITION_UNSPECIFIED": .pieChartLegendPositionUnspecified
            case "BOTTOM_LEGEND": .bottomLegend
            case "LEFT_LEGEND": .leftLegend
            case "RIGHT_LEGEND": .rightLegend
            case "TOP_LEGEND": .topLegend
            case "NO_LEGEND": .noLegend
            case "LABELED_LEGEND": .labeledLegend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pieChartLegendPositionUnspecified: "PIE_CHART_LEGEND_POSITION_UNSPECIFIED"
        case .bottomLegend: "BOTTOM_LEGEND"
        case .leftLegend: "LEFT_LEGEND"
        case .rightLegend: "RIGHT_LEGEND"
        case .topLegend: "TOP_LEGEND"
        case .noLegend: "NO_LEGEND"
        case .labeledLegend: "LABELED_LEGEND"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.PieChartSpec {
    public enum LegendPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pieChartLegendPositionUnspecified
        case bottomLegend
        case leftLegend
        case rightLegend
        case topLegend
        case noLegend
        case labeledLegend
        case other(String)
    }
}
