import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataFilterValueRange: Hashable, Sendable, JSON.Coded {
        @Named("dataFilter")
        public var dataFilter: Google.Sheets.DataFilter?
        @Named("majorDimension")
        public var majorDimension: Google.Sheets.DataFilterValueRange.MajorDimension?
        public var values: [[JSON]]?

        public init(dataFilter: Google.Sheets.DataFilter? = nil, majorDimension: Google.Sheets.DataFilterValueRange.MajorDimension? = nil, values: [[JSON]]? = nil) {
            self.dataFilter = dataFilter
            self.majorDimension = majorDimension
            self.values = values
        }
    }
}

extension Google.Sheets.DataFilterValueRange.MajorDimension {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DIMENSION_UNSPECIFIED": .dimensionUnspecified
            case "ROWS": .rows
            case "COLUMNS": .columns
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dimensionUnspecified: "DIMENSION_UNSPECIFIED"
        case .rows: "ROWS"
        case .columns: "COLUMNS"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DataFilterValueRange {
    public enum MajorDimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dimensionUnspecified
        case rows
        case columns
        case other(String)
    }
}
