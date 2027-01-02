import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreemapChartSpec: Hashable, Sendable, JSON.Coded {
        @Named("colorData")
        public var colorData: Google.Sheets.ChartData?
        @Named("colorScale")
        public var colorScale: Google.Sheets.TreemapChartColorScale?
        @Named("headerColor")
        public var headerColor: Google.Sheets.Color?
        @Named("headerColorStyle")
        public var headerColorStyle: Google.Sheets.ColorStyle?
        @Named("hideTooltips")
        public var hideTooltips: Bool?
        @Named("hintedLevels")
        public var hintedLevels: Int32?
        public var labels: Google.Sheets.ChartData?
        public var levels: Int32?
        @Named("maxValue")
        public var maxValue: Google.ProtocolBuffers.Floating?
        @Named("minValue")
        public var minValue: Google.ProtocolBuffers.Floating?
        @Named("parentLabels")
        public var parentLabels: Google.Sheets.ChartData?
        @Named("sizeData")
        public var sizeData: Google.Sheets.ChartData?
        @Named("textFormat")
        public var textFormat: Google.Sheets.TextFormat?

        @inline(never)
        public init(
            colorData: Google.Sheets.ChartData? = nil,
            colorScale: Google.Sheets.TreemapChartColorScale? = nil,
            headerColor: Google.Sheets.Color? = nil,
            headerColorStyle: Google.Sheets.ColorStyle? = nil,
            hideTooltips: Bool? = nil,
            hintedLevels: Int32? = nil,
            labels: Google.Sheets.ChartData? = nil,
            levels: Int32? = nil,
            maxValue: Google.ProtocolBuffers.Floating? = nil,
            minValue: Google.ProtocolBuffers.Floating? = nil,
            parentLabels: Google.Sheets.ChartData? = nil,
            sizeData: Google.Sheets.ChartData? = nil,
            textFormat: Google.Sheets.TextFormat? = nil
        ) {
            self.colorData = colorData
            self.colorScale = colorScale
            self.headerColor = headerColor
            self.headerColorStyle = headerColorStyle
            self.hideTooltips = hideTooltips
            self.hintedLevels = hintedLevels
            self.labels = labels
            self.levels = levels
            self.maxValue = maxValue
            self.minValue = minValue
            self.parentLabels = parentLabels
            self.sizeData = sizeData
            self.textFormat = textFormat
        }
    }
}
