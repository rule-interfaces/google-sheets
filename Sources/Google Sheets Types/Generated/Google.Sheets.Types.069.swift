import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRangeRequest: Hashable, Sendable, JSON.Coded {
        public var range: Google.Sheets.GridRange?
        @Named("shiftDimension")
        public var shiftDimension: Google.Sheets.DeleteRangeRequest.ShiftDimension?

        public init(range: Google.Sheets.GridRange? = nil, shiftDimension: Google.Sheets.DeleteRangeRequest.ShiftDimension? = nil) {
            self.range = range
            self.shiftDimension = shiftDimension
        }
    }
}

extension Google.Sheets.DeleteRangeRequest.ShiftDimension {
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

extension Google.Sheets.DeleteRangeRequest {
    public enum ShiftDimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dimensionUnspecified
        case rows
        case columns
        case other(String)
    }
}
