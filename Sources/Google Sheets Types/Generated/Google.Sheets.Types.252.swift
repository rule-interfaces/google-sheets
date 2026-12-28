import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DropdownStyle: Hashable, Sendable, JSON.Coded {
        @Named("backgroundColorStyle")
        public var backgroundColorStyle: Google.Sheets.ColorStyle?
        @Named("foregroundColorStyle")
        public var foregroundColorStyle: Google.Sheets.ColorStyle?

        public init(backgroundColorStyle: Google.Sheets.ColorStyle? = nil, foregroundColorStyle: Google.Sheets.ColorStyle? = nil) {
            self.backgroundColorStyle = backgroundColorStyle
            self.foregroundColorStyle = foregroundColorStyle
        }
    }
}
