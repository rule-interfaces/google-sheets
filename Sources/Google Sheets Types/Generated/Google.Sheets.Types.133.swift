import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DimensionRange: Hashable, Sendable, JSON.Coded {
        public var dimension: Google.Sheets.DimensionRange.Dimension?
        @Named("endIndex")
        public var endIndex: Int32?
        @Named("sheetId")
        public var sheetId: Int32?
        @Named("startIndex")
        public var startIndex: Int32?

        public init(dimension: Google.Sheets.DimensionRange.Dimension? = nil, endIndex: Int32? = nil, sheetId: Int32? = nil, startIndex: Int32? = nil) {
            self.dimension = dimension
            self.endIndex = endIndex
            self.sheetId = sheetId
            self.startIndex = startIndex
        }
    }
}

extension Google.Sheets.DimensionRange.Dimension {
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

extension Google.Sheets.DimensionRange {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dimensionUnspecified
        case rows
        case columns
        case other(String)
    }
}
