import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GridProperties: Hashable, Sendable, JSON.Coded {
        @Named("columnCount")
        public var columnCount: Int32?
        @Named("columnGroupControlAfter")
        public var columnGroupControlAfter: Bool?
        @Named("frozenColumnCount")
        public var frozenColumnCount: Int32?
        @Named("frozenRowCount")
        public var frozenRowCount: Int32?
        @Named("hideGridlines")
        public var hideGridlines: Bool?
        @Named("rowCount")
        public var rowCount: Int32?
        @Named("rowGroupControlAfter")
        public var rowGroupControlAfter: Bool?

        public init(
            columnCount: Int32? = nil,
            columnGroupControlAfter: Bool? = nil,
            frozenColumnCount: Int32? = nil,
            frozenRowCount: Int32? = nil,
            hideGridlines: Bool? = nil,
            rowCount: Int32? = nil,
            rowGroupControlAfter: Bool? = nil
        ) {
            self.columnCount = columnCount
            self.columnGroupControlAfter = columnGroupControlAfter
            self.frozenColumnCount = frozenColumnCount
            self.frozenRowCount = frozenRowCount
            self.hideGridlines = hideGridlines
            self.rowCount = rowCount
            self.rowGroupControlAfter = rowGroupControlAfter
        }
    }
}
