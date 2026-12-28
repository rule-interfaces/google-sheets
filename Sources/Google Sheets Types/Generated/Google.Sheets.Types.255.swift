import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicSeriesDataPointStyleOverride: Hashable, Sendable, JSON.Coded {
        public var color: Google.Sheets.Color?
        @Named("colorStyle")
        public var colorStyle: Google.Sheets.ColorStyle?
        public var index: Int32?
        @Named("pointStyle")
        public var pointStyle: Google.Sheets.PointStyle?

        public init(color: Google.Sheets.Color? = nil, colorStyle: Google.Sheets.ColorStyle? = nil, index: Int32? = nil, pointStyle: Google.Sheets.PointStyle? = nil) {
            self.color = color
            self.colorStyle = colorStyle
            self.index = index
            self.pointStyle = pointStyle
        }
    }
}
