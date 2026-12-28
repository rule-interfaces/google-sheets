import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortRangeRequest: Hashable, Sendable, JSON.Coded {
        public var range: Google.Sheets.GridRange?
        @Named("sortSpecs")
        public var sortSpecs: [Google.Sheets.SortSpec]?

        public init(range: Google.Sheets.GridRange? = nil, sortSpecs: [Google.Sheets.SortSpec]? = nil) {
            self.range = range
            self.sortSpecs = sortSpecs
        }
    }
}
