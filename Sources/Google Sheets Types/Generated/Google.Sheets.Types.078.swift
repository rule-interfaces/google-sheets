import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeCellsRequest: Hashable, Sendable, JSON.Coded {
        @Named("mergeType")
        public var mergeType: Google.Sheets.MergeCellsRequest.MergeType?
        public var range: Google.Sheets.GridRange?

        public init(mergeType: Google.Sheets.MergeCellsRequest.MergeType? = nil, range: Google.Sheets.GridRange? = nil) {
            self.mergeType = mergeType
            self.range = range
        }
    }
}

extension Google.Sheets.MergeCellsRequest.MergeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MERGE_ALL": .mergeAll
            case "MERGE_COLUMNS": .mergeColumns
            case "MERGE_ROWS": .mergeRows
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mergeAll: "MERGE_ALL"
        case .mergeColumns: "MERGE_COLUMNS"
        case .mergeRows: "MERGE_ROWS"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.MergeCellsRequest {
    public enum MergeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mergeAll
        case mergeColumns
        case mergeRows
        case other(String)
    }
}
