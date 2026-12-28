import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GridRange: Hashable, Sendable, JSON.Coded {
        @Named("endColumnIndex")
        public var endColumnIndex: Int32?
        @Named("endRowIndex")
        public var endRowIndex: Int32?
        @Named("sheetId")
        public var sheetId: Int32?
        @Named("startColumnIndex")
        public var startColumnIndex: Int32?
        @Named("startRowIndex")
        public var startRowIndex: Int32?

        public init(endColumnIndex: Int32? = nil, endRowIndex: Int32? = nil, sheetId: Int32? = nil, startColumnIndex: Int32? = nil, startRowIndex: Int32? = nil) {
            self.endColumnIndex = endColumnIndex
            self.endRowIndex = endRowIndex
            self.sheetId = sheetId
            self.startColumnIndex = startColumnIndex
            self.startRowIndex = startRowIndex
        }
    }
}
