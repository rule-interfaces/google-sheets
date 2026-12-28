import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TreemapChartColorScale: Hashable, Sendable, JSON.Coded {
        @Named("maxValueColor")
        public var maxValueColor: Google.Sheets.Color?
        @Named("maxValueColorStyle")
        public var maxValueColorStyle: Google.Sheets.ColorStyle?
        @Named("midValueColor")
        public var midValueColor: Google.Sheets.Color?
        @Named("midValueColorStyle")
        public var midValueColorStyle: Google.Sheets.ColorStyle?
        @Named("minValueColor")
        public var minValueColor: Google.Sheets.Color?
        @Named("minValueColorStyle")
        public var minValueColorStyle: Google.Sheets.ColorStyle?
        @Named("noDataColor")
        public var noDataColor: Google.Sheets.Color?
        @Named("noDataColorStyle")
        public var noDataColorStyle: Google.Sheets.ColorStyle?

        public init(
            maxValueColor: Google.Sheets.Color? = nil,
            maxValueColorStyle: Google.Sheets.ColorStyle? = nil,
            midValueColor: Google.Sheets.Color? = nil,
            midValueColorStyle: Google.Sheets.ColorStyle? = nil,
            minValueColor: Google.Sheets.Color? = nil,
            minValueColorStyle: Google.Sheets.ColorStyle? = nil,
            noDataColor: Google.Sheets.Color? = nil,
            noDataColorStyle: Google.Sheets.ColorStyle? = nil
        ) {
            self.maxValueColor = maxValueColor
            self.maxValueColorStyle = maxValueColorStyle
            self.midValueColor = midValueColor
            self.midValueColorStyle = midValueColorStyle
            self.minValueColor = minValueColor
            self.minValueColorStyle = minValueColorStyle
            self.noDataColor = noDataColor
            self.noDataColorStyle = noDataColorStyle
        }
    }
}
