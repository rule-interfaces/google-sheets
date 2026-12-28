import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedRange: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var editors: Google.Sheets.Editors?
        @Named("namedRangeId")
        public var namedRangeId: String?
        @Named("protectedRangeId")
        public var protectedRangeId: Int32?
        public var range: Google.Sheets.GridRange?
        @Named("requestingUserCanEdit")
        public var requestingUserCanEdit: Bool?
        @Named("tableId")
        public var tableId: String?
        @Named("unprotectedRanges")
        public var unprotectedRanges: [Google.Sheets.GridRange]?
        @Named("warningOnly")
        public var warningOnly: Bool?

        public init(
            description: String? = nil,
            editors: Google.Sheets.Editors? = nil,
            namedRangeId: String? = nil,
            protectedRangeId: Int32? = nil,
            range: Google.Sheets.GridRange? = nil,
            requestingUserCanEdit: Bool? = nil,
            tableId: String? = nil,
            unprotectedRanges: [Google.Sheets.GridRange]? = nil,
            warningOnly: Bool? = nil
        ) {
            self.description = description
            self.editors = editors
            self.namedRangeId = namedRangeId
            self.protectedRangeId = protectedRangeId
            self.range = range
            self.requestingUserCanEdit = requestingUserCanEdit
            self.tableId = tableId
            self.unprotectedRanges = unprotectedRanges
            self.warningOnly = warningOnly
        }
    }
}
