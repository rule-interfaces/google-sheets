import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PivotTable: Hashable, Sendable, JSON.Coded {
        public var columns: [Google.Sheets.PivotGroup]?
        public var criteria: [String: Google.Sheets.PivotFilterCriteria]?
        @Named("dataExecutionStatus")
        public var dataExecutionStatus: Google.Sheets.DataExecutionStatus?
        @Named("dataSourceId")
        public var dataSourceId: String?
        @Named("filterSpecs")
        public var filterSpecs: [Google.Sheets.PivotFilterSpec]?
        public var rows: [Google.Sheets.PivotGroup]?
        public var source: Google.Sheets.GridRange?
        @Named("valueLayout")
        public var valueLayout: Google.Sheets.PivotTable.ValueLayout?
        public var values: [Google.Sheets.PivotValue]?

        public init(
            columns: [Google.Sheets.PivotGroup]? = nil,
            criteria: [String: Google.Sheets.PivotFilterCriteria]? = nil,
            dataExecutionStatus: Google.Sheets.DataExecutionStatus? = nil,
            dataSourceId: String? = nil,
            filterSpecs: [Google.Sheets.PivotFilterSpec]? = nil,
            rows: [Google.Sheets.PivotGroup]? = nil,
            source: Google.Sheets.GridRange? = nil,
            valueLayout: Google.Sheets.PivotTable.ValueLayout? = nil,
            values: [Google.Sheets.PivotValue]? = nil
        ) {
            self.columns = columns
            self.criteria = criteria
            self.dataExecutionStatus = dataExecutionStatus
            self.dataSourceId = dataSourceId
            self.filterSpecs = filterSpecs
            self.rows = rows
            self.source = source
            self.valueLayout = valueLayout
            self.values = values
        }
    }
}

extension Google.Sheets.PivotTable.ValueLayout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HORIZONTAL": .horizontal
            case "VERTICAL": .vertical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .horizontal: "HORIZONTAL"
        case .vertical: "VERTICAL"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.PivotTable {
    public enum ValueLayout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case horizontal
        case vertical
        case other(String)
    }
}
