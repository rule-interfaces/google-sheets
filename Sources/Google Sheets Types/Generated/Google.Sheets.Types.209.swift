import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgChartSpec: Hashable, Sendable, JSON.Coded {
        public var labels: Google.Sheets.ChartData?
        @Named("nodeColor")
        public var nodeColor: Google.Sheets.Color?
        @Named("nodeColorStyle")
        public var nodeColorStyle: Google.Sheets.ColorStyle?
        @Named("nodeSize")
        public var nodeSize: Google.Sheets.OrgChartSpec.NodeSize?
        @Named("parentLabels")
        public var parentLabels: Google.Sheets.ChartData?
        @Named("selectedNodeColor")
        public var selectedNodeColor: Google.Sheets.Color?
        @Named("selectedNodeColorStyle")
        public var selectedNodeColorStyle: Google.Sheets.ColorStyle?
        public var tooltips: Google.Sheets.ChartData?

        public init(
            labels: Google.Sheets.ChartData? = nil,
            nodeColor: Google.Sheets.Color? = nil,
            nodeColorStyle: Google.Sheets.ColorStyle? = nil,
            nodeSize: Google.Sheets.OrgChartSpec.NodeSize? = nil,
            parentLabels: Google.Sheets.ChartData? = nil,
            selectedNodeColor: Google.Sheets.Color? = nil,
            selectedNodeColorStyle: Google.Sheets.ColorStyle? = nil,
            tooltips: Google.Sheets.ChartData? = nil
        ) {
            self.labels = labels
            self.nodeColor = nodeColor
            self.nodeColorStyle = nodeColorStyle
            self.nodeSize = nodeSize
            self.parentLabels = parentLabels
            self.selectedNodeColor = selectedNodeColor
            self.selectedNodeColorStyle = selectedNodeColorStyle
            self.tooltips = tooltips
        }
    }
}

extension Google.Sheets.OrgChartSpec.NodeSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORG_CHART_LABEL_SIZE_UNSPECIFIED": .orgChartLabelSizeUnspecified
            case "SMALL": .small
            case "MEDIUM": .medium
            case "LARGE": .large
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orgChartLabelSizeUnspecified: "ORG_CHART_LABEL_SIZE_UNSPECIFIED"
        case .small: "SMALL"
        case .medium: "MEDIUM"
        case .large: "LARGE"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.OrgChartSpec {
    public enum NodeSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orgChartLabelSizeUnspecified
        case small
        case medium
        case large
        case other(String)
    }
}
