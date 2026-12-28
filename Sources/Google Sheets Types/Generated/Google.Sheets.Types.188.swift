import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BandingProperties: Hashable, Sendable, JSON.Coded {
        @Named("firstBandColor")
        public var firstBandColor: Google.Sheets.Color?
        @Named("firstBandColorStyle")
        public var firstBandColorStyle: Google.Sheets.ColorStyle?
        @Named("footerColor")
        public var footerColor: Google.Sheets.Color?
        @Named("footerColorStyle")
        public var footerColorStyle: Google.Sheets.ColorStyle?
        @Named("headerColor")
        public var headerColor: Google.Sheets.Color?
        @Named("headerColorStyle")
        public var headerColorStyle: Google.Sheets.ColorStyle?
        @Named("secondBandColor")
        public var secondBandColor: Google.Sheets.Color?
        @Named("secondBandColorStyle")
        public var secondBandColorStyle: Google.Sheets.ColorStyle?

        public init(
            firstBandColor: Google.Sheets.Color? = nil,
            firstBandColorStyle: Google.Sheets.ColorStyle? = nil,
            footerColor: Google.Sheets.Color? = nil,
            footerColorStyle: Google.Sheets.ColorStyle? = nil,
            headerColor: Google.Sheets.Color? = nil,
            headerColorStyle: Google.Sheets.ColorStyle? = nil,
            secondBandColor: Google.Sheets.Color? = nil,
            secondBandColorStyle: Google.Sheets.ColorStyle? = nil
        ) {
            self.firstBandColor = firstBandColor
            self.firstBandColorStyle = firstBandColorStyle
            self.footerColor = footerColor
            self.footerColorStyle = footerColorStyle
            self.headerColor = headerColor
            self.headerColorStyle = headerColorStyle
            self.secondBandColor = secondBandColor
            self.secondBandColorStyle = secondBandColorStyle
        }
    }
}
