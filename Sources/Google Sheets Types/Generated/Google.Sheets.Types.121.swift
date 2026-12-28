import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BasicFilter: Hashable, Sendable, JSON.Coded {
        public var criteria: [String: Google.Sheets.FilterCriteria]?
        @Named("filterSpecs")
        public var filterSpecs: [Google.Sheets.FilterSpec]?
        public var range: Google.Sheets.GridRange?
        @Named("sortSpecs")
        public var sortSpecs: [Google.Sheets.SortSpec]?
        @Named("tableId")
        public var tableId: String?

        public init(
            criteria: [String: Google.Sheets.FilterCriteria]? = nil,
            filterSpecs: [Google.Sheets.FilterSpec]? = nil,
            range: Google.Sheets.GridRange? = nil,
            sortSpecs: [Google.Sheets.SortSpec]? = nil,
            tableId: String? = nil
        ) {
            self.criteria = criteria
            self.filterSpecs = filterSpecs
            self.range = range
            self.sortSpecs = sortSpecs
            self.tableId = tableId
        }
    }
}
