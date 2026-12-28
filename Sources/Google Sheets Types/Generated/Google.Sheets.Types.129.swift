import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterView: Hashable, Sendable, JSON.Coded {
        public var criteria: [String: Google.Sheets.FilterCriteria]?
        @Named("filterSpecs")
        public var filterSpecs: [Google.Sheets.FilterSpec]?
        @Named("filterViewId")
        public var filterViewId: Int32?
        @Named("namedRangeId")
        public var namedRangeId: String?
        public var range: Google.Sheets.GridRange?
        @Named("sortSpecs")
        public var sortSpecs: [Google.Sheets.SortSpec]?
        @Named("tableId")
        public var tableId: String?
        public var title: String?

        public init(
            criteria: [String: Google.Sheets.FilterCriteria]? = nil,
            filterSpecs: [Google.Sheets.FilterSpec]? = nil,
            filterViewId: Int32? = nil,
            namedRangeId: String? = nil,
            range: Google.Sheets.GridRange? = nil,
            sortSpecs: [Google.Sheets.SortSpec]? = nil,
            tableId: String? = nil,
            title: String? = nil
        ) {
            self.criteria = criteria
            self.filterSpecs = filterSpecs
            self.filterViewId = filterViewId
            self.namedRangeId = namedRangeId
            self.range = range
            self.sortSpecs = sortSpecs
            self.tableId = tableId
            self.title = title
        }
    }
}
