import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaterfallChartSpec: Hashable, Sendable, JSON.Coded {
        @Named("connectorLineStyle")
        public var connectorLineStyle: Google.Sheets.LineStyle?
        public var domain: Google.Sheets.WaterfallChartDomain?
        @Named("firstValueIsTotal")
        public var firstValueIsTotal: Bool?
        @Named("hideConnectorLines")
        public var hideConnectorLines: Bool?
        public var series: [Google.Sheets.WaterfallChartSeries]?
        @Named("stackedType")
        public var stackedType: Google.Sheets.WaterfallChartSpec.StackedType?
        @Named("totalDataLabel")
        public var totalDataLabel: Google.Sheets.DataLabel?

        public init(
            connectorLineStyle: Google.Sheets.LineStyle? = nil,
            domain: Google.Sheets.WaterfallChartDomain? = nil,
            firstValueIsTotal: Bool? = nil,
            hideConnectorLines: Bool? = nil,
            series: [Google.Sheets.WaterfallChartSeries]? = nil,
            stackedType: Google.Sheets.WaterfallChartSpec.StackedType? = nil,
            totalDataLabel: Google.Sheets.DataLabel? = nil
        ) {
            self.connectorLineStyle = connectorLineStyle
            self.domain = domain
            self.firstValueIsTotal = firstValueIsTotal
            self.hideConnectorLines = hideConnectorLines
            self.series = series
            self.stackedType = stackedType
            self.totalDataLabel = totalDataLabel
        }
    }
}

extension Google.Sheets.WaterfallChartSpec.StackedType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WATERFALL_STACKED_TYPE_UNSPECIFIED": .waterfallStackedTypeUnspecified
            case "STACKED": .stacked
            case "SEQUENTIAL": .sequential
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .waterfallStackedTypeUnspecified: "WATERFALL_STACKED_TYPE_UNSPECIFIED"
        case .stacked: "STACKED"
        case .sequential: "SEQUENTIAL"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.WaterfallChartSpec {
    public enum StackedType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waterfallStackedTypeUnspecified
        case stacked
        case sequential
        case other(String)
    }
}
