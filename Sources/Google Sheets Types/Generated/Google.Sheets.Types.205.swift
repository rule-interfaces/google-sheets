import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BubbleChartSpec: Hashable, Sendable, JSON.Coded {
        @Named("bubbleBorderColor")
        public var bubbleBorderColor: Google.Sheets.Color?
        @Named("bubbleBorderColorStyle")
        public var bubbleBorderColorStyle: Google.Sheets.ColorStyle?
        @Named("bubbleLabels")
        public var bubbleLabels: Google.Sheets.ChartData?
        @Named("bubbleMaxRadiusSize")
        public var bubbleMaxRadiusSize: Int32?
        @Named("bubbleMinRadiusSize")
        public var bubbleMinRadiusSize: Int32?
        @Named("bubbleOpacity")
        public var bubbleOpacity: Google.ProtocolBuffers.Floating?
        @Named("bubbleSizes")
        public var bubbleSizes: Google.Sheets.ChartData?
        @Named("bubbleTextStyle")
        public var bubbleTextStyle: Google.Sheets.TextFormat?
        public var domain: Google.Sheets.ChartData?
        @Named("groupIds")
        public var groupIds: Google.Sheets.ChartData?
        @Named("legendPosition")
        public var legendPosition: Google.Sheets.BubbleChartSpec.LegendPosition?
        public var series: Google.Sheets.ChartData?

        @inline(never)
        public init(
            bubbleBorderColor: Google.Sheets.Color? = nil,
            bubbleBorderColorStyle: Google.Sheets.ColorStyle? = nil,
            bubbleLabels: Google.Sheets.ChartData? = nil,
            bubbleMaxRadiusSize: Int32? = nil,
            bubbleMinRadiusSize: Int32? = nil,
            bubbleOpacity: Google.ProtocolBuffers.Floating? = nil,
            bubbleSizes: Google.Sheets.ChartData? = nil,
            bubbleTextStyle: Google.Sheets.TextFormat? = nil,
            domain: Google.Sheets.ChartData? = nil,
            groupIds: Google.Sheets.ChartData? = nil,
            legendPosition: Google.Sheets.BubbleChartSpec.LegendPosition? = nil,
            series: Google.Sheets.ChartData? = nil
        ) {
            self.bubbleBorderColor = bubbleBorderColor
            self.bubbleBorderColorStyle = bubbleBorderColorStyle
            self.bubbleLabels = bubbleLabels
            self.bubbleMaxRadiusSize = bubbleMaxRadiusSize
            self.bubbleMinRadiusSize = bubbleMinRadiusSize
            self.bubbleOpacity = bubbleOpacity
            self.bubbleSizes = bubbleSizes
            self.bubbleTextStyle = bubbleTextStyle
            self.domain = domain
            self.groupIds = groupIds
            self.legendPosition = legendPosition
            self.series = series
        }
    }
}

extension Google.Sheets.BubbleChartSpec.LegendPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUBBLE_CHART_LEGEND_POSITION_UNSPECIFIED": .bubbleChartLegendPositionUnspecified
            case "BOTTOM_LEGEND": .bottomLegend
            case "LEFT_LEGEND": .leftLegend
            case "RIGHT_LEGEND": .rightLegend
            case "TOP_LEGEND": .topLegend
            case "NO_LEGEND": .noLegend
            case "INSIDE_LEGEND": .insideLegend
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bubbleChartLegendPositionUnspecified: "BUBBLE_CHART_LEGEND_POSITION_UNSPECIFIED"
        case .bottomLegend: "BOTTOM_LEGEND"
        case .leftLegend: "LEFT_LEGEND"
        case .rightLegend: "RIGHT_LEGEND"
        case .topLegend: "TOP_LEGEND"
        case .noLegend: "NO_LEGEND"
        case .insideLegend: "INSIDE_LEGEND"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.BubbleChartSpec {
    public enum LegendPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bubbleChartLegendPositionUnspecified
        case bottomLegend
        case leftLegend
        case rightLegend
        case topLegend
        case noLegend
        case insideLegend
        case other(String)
    }
}
