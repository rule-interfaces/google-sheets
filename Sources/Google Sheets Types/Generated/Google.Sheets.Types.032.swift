import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ColorStyle: Hashable, Sendable, JSON.Coded {
        @Named("rgbColor")
        public var rgbColor: Google.Sheets.Color?
        @Named("themeColor")
        public var themeColor: Google.Sheets.ColorStyle.ThemeColor?

        public init(rgbColor: Google.Sheets.Color? = nil, themeColor: Google.Sheets.ColorStyle.ThemeColor? = nil) {
            self.rgbColor = rgbColor
            self.themeColor = themeColor
        }
    }
}

extension Google.Sheets.ColorStyle.ThemeColor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "THEME_COLOR_TYPE_UNSPECIFIED": .themeColorTypeUnspecified
            case "TEXT": .text
            case "BACKGROUND": .background
            case "ACCENT1": .accent1
            case "ACCENT2": .accent2
            case "ACCENT3": .accent3
            case "ACCENT4": .accent4
            case "ACCENT5": .accent5
            case "ACCENT6": .accent6
            case "LINK": .link
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .themeColorTypeUnspecified: "THEME_COLOR_TYPE_UNSPECIFIED"
        case .text: "TEXT"
        case .background: "BACKGROUND"
        case .accent1: "ACCENT1"
        case .accent2: "ACCENT2"
        case .accent3: "ACCENT3"
        case .accent4: "ACCENT4"
        case .accent5: "ACCENT5"
        case .accent6: "ACCENT6"
        case .link: "LINK"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.ColorStyle {
    public enum ThemeColor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case themeColorTypeUnspecified
        case text
        case background
        case accent1
        case accent2
        case accent3
        case accent4
        case accent5
        case accent6
        case link
        case other(String)
    }
}
