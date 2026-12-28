import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Table: Hashable, Sendable, JSON.Coded {
        @Named("columnProperties")
        public var columnProperties: [Google.Sheets.TableColumnProperties]?
        public var name: String?
        public var range: Google.Sheets.GridRange?
        @Named("rowsProperties")
        public var rowsProperties: Google.Sheets.TableRowsProperties?
        @Named("tableId")
        public var tableId: String?

        public init(
            columnProperties: [Google.Sheets.TableColumnProperties]? = nil,
            name: String? = nil,
            range: Google.Sheets.GridRange? = nil,
            rowsProperties: Google.Sheets.TableRowsProperties? = nil,
            tableId: String? = nil
        ) {
            self.columnProperties = columnProperties
            self.name = name
            self.range = range
            self.rowsProperties = rowsProperties
            self.tableId = tableId
        }
    }
}
