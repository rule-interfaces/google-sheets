import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalFormatRule: Hashable, Sendable, JSON.Coded {
        @Named("booleanRule")
        public var booleanRule: Google.Sheets.BooleanRule?
        @Named("gradientRule")
        public var gradientRule: Google.Sheets.GradientRule?
        public var ranges: [Google.Sheets.GridRange]?

        @inline(never)
        public init(booleanRule: Google.Sheets.BooleanRule? = nil, gradientRule: Google.Sheets.GradientRule? = nil, ranges: [Google.Sheets.GridRange]? = nil) {
            self.booleanRule = booleanRule
            self.gradientRule = gradientRule
            self.ranges = ranges
        }
    }
}
