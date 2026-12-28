public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Borders: Hashable, Sendable, JSON.Coded {
        public var bottom: Google.Sheets.Border?
        public var left: Google.Sheets.Border?
        public var right: Google.Sheets.Border?
        public var top: Google.Sheets.Border?

        public init(bottom: Google.Sheets.Border? = nil, left: Google.Sheets.Border? = nil, right: Google.Sheets.Border? = nil, top: Google.Sheets.Border? = nil) {
            self.bottom = bottom
            self.left = left
            self.right = right
            self.top = top
        }
    }
}
