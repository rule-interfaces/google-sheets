import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceAndDestination: Hashable, Sendable, JSON.Coded {
        public var dimension: Google.Sheets.SourceAndDestination.Dimension?
        @Named("fillLength")
        public var fillLength: Int32?
        public var source: Google.Sheets.GridRange?

        public init(dimension: Google.Sheets.SourceAndDestination.Dimension? = nil, fillLength: Int32? = nil, source: Google.Sheets.GridRange? = nil) {
            self.dimension = dimension
            self.fillLength = fillLength
            self.source = source
        }
    }
}

extension Google.Sheets.SourceAndDestination.Dimension {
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

extension Google.Sheets.SourceAndDestination {
    public enum Dimension: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dimensionUnspecified
        case rows
        case columns
        case other(String)
    }
}
