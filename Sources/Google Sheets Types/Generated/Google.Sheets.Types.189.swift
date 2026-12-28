import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterCriteria: Hashable, Sendable, JSON.Coded {
        public var condition: Google.Sheets.BooleanCondition?
        @Named("hiddenValues")
        public var hiddenValues: [String]?
        @Named("visibleBackgroundColor")
        public var visibleBackgroundColor: Google.Sheets.Color?
        @Named("visibleBackgroundColorStyle")
        public var visibleBackgroundColorStyle: Google.Sheets.ColorStyle?
        @Named("visibleForegroundColor")
        public var visibleForegroundColor: Google.Sheets.Color?
        @Named("visibleForegroundColorStyle")
        public var visibleForegroundColorStyle: Google.Sheets.ColorStyle?

        public init(
            condition: Google.Sheets.BooleanCondition? = nil,
            hiddenValues: [String]? = nil,
            visibleBackgroundColor: Google.Sheets.Color? = nil,
            visibleBackgroundColorStyle: Google.Sheets.ColorStyle? = nil,
            visibleForegroundColor: Google.Sheets.Color? = nil,
            visibleForegroundColorStyle: Google.Sheets.ColorStyle? = nil
        ) {
            self.condition = condition
            self.hiddenValues = hiddenValues
            self.visibleBackgroundColor = visibleBackgroundColor
            self.visibleBackgroundColorStyle = visibleBackgroundColorStyle
            self.visibleForegroundColor = visibleForegroundColor
            self.visibleForegroundColorStyle = visibleForegroundColorStyle
        }
    }
}
