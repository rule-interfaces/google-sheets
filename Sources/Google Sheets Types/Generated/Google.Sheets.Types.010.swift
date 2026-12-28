import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValueRange: Hashable, Sendable, JSON.Coded {
        @Named("majorDimension")
        public var majorDimension: Google.Sheets.ValueRange.MajorDimension?
        public var range: String?
        public var values: [[JSON]]?

        public init(majorDimension: Google.Sheets.ValueRange.MajorDimension? = nil, range: String? = nil, values: [[JSON]]? = nil) {
            self.majorDimension = majorDimension
            self.range = range
            self.values = values
        }
    }
}

extension Google.Sheets.ValueRange.MajorDimension {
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

extension Google.Sheets.ValueRange {
    public enum MajorDimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dimensionUnspecified
        case rows
        case columns
        case other(String)
    }
}
