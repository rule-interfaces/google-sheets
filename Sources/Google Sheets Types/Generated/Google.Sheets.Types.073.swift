import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DuplicateSheetRequest: Hashable, Sendable, JSON.Coded {
        @Named("insertSheetIndex")
        public var insertSheetIndex: Int32?
        @Named("newSheetId")
        public var newSheetId: Int32?
        @Named("newSheetName")
        public var newSheetName: String?
        @Named("sourceSheetId")
        public var sourceSheetId: Int32?

        public init(insertSheetIndex: Int32? = nil, newSheetId: Int32? = nil, newSheetName: String? = nil, sourceSheetId: Int32? = nil) {
            self.insertSheetIndex = insertSheetIndex
            self.newSheetId = newSheetId
            self.newSheetName = newSheetName
            self.sourceSheetId = sourceSheetId
        }
    }
}
