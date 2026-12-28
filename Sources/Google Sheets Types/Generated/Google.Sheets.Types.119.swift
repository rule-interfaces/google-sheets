import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpreadsheetTheme: Hashable, Sendable, JSON.Coded {
        @Named("primaryFontFamily")
        public var primaryFontFamily: String?
        @Named("themeColors")
        public var themeColors: [Google.Sheets.ThemeColorPair]?

        public init(primaryFontFamily: String? = nil, themeColors: [Google.Sheets.ThemeColorPair]? = nil) {
            self.primaryFontFamily = primaryFontFamily
            self.themeColors = themeColors
        }
    }
}
