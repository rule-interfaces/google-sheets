import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableColumnProperties: Hashable, Sendable, JSON.Coded {
        @Named("columnIndex")
        public var columnIndex: Int32?
        @Named("columnName")
        public var columnName: String?
        @Named("columnType")
        public var columnType: Google.Sheets.TableColumnProperties.ColumnType?
        @Named("dataValidationRule")
        public var dataValidationRule: Google.Sheets.TableColumnDataValidationRule?

        public init(
            columnIndex: Int32? = nil,
            columnName: String? = nil,
            columnType: Google.Sheets.TableColumnProperties.ColumnType? = nil,
            dataValidationRule: Google.Sheets.TableColumnDataValidationRule? = nil
        ) {
            self.columnIndex = columnIndex
            self.columnName = columnName
            self.columnType = columnType
            self.dataValidationRule = dataValidationRule
        }
    }
}

extension Google.Sheets.TableColumnProperties.ColumnType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COLUMN_TYPE_UNSPECIFIED": .columnTypeUnspecified
            case "DOUBLE": .double
            case "CURRENCY": .currency
            case "PERCENT": .percent
            case "DATE": .date
            case "TIME": .time
            case "DATE_TIME": .dateTime
            case "TEXT": .text
            case "BOOLEAN": .boolean
            case "DROPDOWN": .dropdown
            case "FILES_CHIP": .filesChip
            case "PEOPLE_CHIP": .peopleChip
            case "FINANCE_CHIP": .financeChip
            case "PLACE_CHIP": .placeChip
            case "RATINGS_CHIP": .ratingsChip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .columnTypeUnspecified: "COLUMN_TYPE_UNSPECIFIED"
        case .double: "DOUBLE"
        case .currency: "CURRENCY"
        case .percent: "PERCENT"
        case .date: "DATE"
        case .time: "TIME"
        case .dateTime: "DATE_TIME"
        case .text: "TEXT"
        case .boolean: "BOOLEAN"
        case .dropdown: "DROPDOWN"
        case .filesChip: "FILES_CHIP"
        case .peopleChip: "PEOPLE_CHIP"
        case .financeChip: "FINANCE_CHIP"
        case .placeChip: "PLACE_CHIP"
        case .ratingsChip: "RATINGS_CHIP"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.TableColumnProperties {
    public enum ColumnType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case columnTypeUnspecified
        case double
        case currency
        case percent
        case date
        case time
        case dateTime
        case text
        case boolean
        case dropdown
        case filesChip
        case peopleChip
        case financeChip
        case placeChip
        case ratingsChip
        case other(String)
    }
}
