import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBordersRequest: Hashable, Sendable, JSON.Coded {
        public var bottom: Google.Sheets.Border?
        @Named("innerHorizontal")
        public var innerHorizontal: Google.Sheets.Border?
        @Named("innerVertical")
        public var innerVertical: Google.Sheets.Border?
        public var left: Google.Sheets.Border?
        public var range: Google.Sheets.GridRange?
        public var right: Google.Sheets.Border?
        public var top: Google.Sheets.Border?

        @inline(never)
        public init(
            bottom: Google.Sheets.Border? = nil,
            innerHorizontal: Google.Sheets.Border? = nil,
            innerVertical: Google.Sheets.Border? = nil,
            left: Google.Sheets.Border? = nil,
            range: Google.Sheets.GridRange? = nil,
            right: Google.Sheets.Border? = nil,
            top: Google.Sheets.Border? = nil
        ) {
            self.bottom = bottom
            self.innerHorizontal = innerHorizontal
            self.innerVertical = innerVertical
            self.left = left
            self.range = range
            self.right = right
            self.top = top
        }
    }
}
