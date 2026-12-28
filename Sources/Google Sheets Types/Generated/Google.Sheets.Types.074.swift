import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindReplaceRequest: Hashable, Sendable, JSON.Coded {
        @Named("allSheets")
        public var allSheets: Bool?
        public var find: String?
        @Named("includeFormulas")
        public var includeFormulas: Bool?
        @Named("matchCase")
        public var matchCase: Bool?
        @Named("matchEntireCell")
        public var matchEntireCell: Bool?
        public var range: Google.Sheets.GridRange?
        public var replacement: String?
        @Named("searchByRegex")
        public var searchByRegex: Bool?
        @Named("sheetId")
        public var sheetId: Int32?

        public init(
            allSheets: Bool? = nil,
            find: String? = nil,
            includeFormulas: Bool? = nil,
            matchCase: Bool? = nil,
            matchEntireCell: Bool? = nil,
            range: Google.Sheets.GridRange? = nil,
            replacement: String? = nil,
            searchByRegex: Bool? = nil,
            sheetId: Int32? = nil
        ) {
            self.allSheets = allSheets
            self.find = find
            self.includeFormulas = includeFormulas
            self.matchCase = matchCase
            self.matchEntireCell = matchEntireCell
            self.range = range
            self.replacement = replacement
            self.searchByRegex = searchByRegex
            self.sheetId = sheetId
        }
    }
}
