import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableRowsProperties: Hashable, Sendable, JSON.Coded {
        @Named("firstBandColorStyle")
        public var firstBandColorStyle: Google.Sheets.ColorStyle?
        @Named("footerColorStyle")
        public var footerColorStyle: Google.Sheets.ColorStyle?
        @Named("headerColorStyle")
        public var headerColorStyle: Google.Sheets.ColorStyle?
        @Named("secondBandColorStyle")
        public var secondBandColorStyle: Google.Sheets.ColorStyle?

        public init(
            firstBandColorStyle: Google.Sheets.ColorStyle? = nil,
            footerColorStyle: Google.Sheets.ColorStyle? = nil,
            headerColorStyle: Google.Sheets.ColorStyle? = nil,
            secondBandColorStyle: Google.Sheets.ColorStyle? = nil
        ) {
            self.firstBandColorStyle = firstBandColorStyle
            self.footerColorStyle = footerColorStyle
            self.headerColorStyle = headerColorStyle
            self.secondBandColorStyle = secondBandColorStyle
        }
    }
}
