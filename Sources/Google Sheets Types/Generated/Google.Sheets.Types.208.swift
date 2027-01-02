import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistogramChartSpec: Hashable, Sendable, JSON.Coded {
        @Named("bucketSize")
        public var bucketSize: Google.ProtocolBuffers.Floating?
        @Named("legendPosition")
        public var legendPosition: Google.Sheets.HistogramChartSpec.LegendPosition?
        @Named("outlierPercentile")
        public var outlierPercentile: Google.ProtocolBuffers.Floating?
        public var series: [Google.Sheets.HistogramSeries]?
        @Named("showItemDividers")
        public var showItemDividers: Bool?

        public init(
            bucketSize: Google.ProtocolBuffers.Floating? = nil,
            legendPosition: Google.Sheets.HistogramChartSpec.LegendPosition? = nil,
            outlierPercentile: Google.ProtocolBuffers.Floating? = nil,
            series: [Google.Sheets.HistogramSeries]? = nil,
            showItemDividers: Bool? = nil
        ) {
            self.bucketSize = bucketSize
            self.legendPosition = legendPosition
            self.outlierPercentile = outlierPercentile
            self.series = series
            self.showItemDividers = showItemDividers
        }
    }
}

extension Google.Sheets.HistogramChartSpec.LegendPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HISTOGRAM_CHART_LEGEND_POSITION_UNSPECIFIED": .histogramChartLegendPositionUnspecified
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
        case .histogramChartLegendPositionUnspecified: "HISTOGRAM_CHART_LEGEND_POSITION_UNSPECIFIED"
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

extension Google.Sheets.HistogramChartSpec {
    public enum LegendPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case histogramChartLegendPositionUnspecified
        case bottomLegend
        case leftLegend
        case rightLegend
        case topLegend
        case noLegend
        case insideLegend
        case other(String)
    }
}
