import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceObjectReference: Hashable, Sendable, JSON.Coded {
        @Named("chartId")
        public var chartId: Int32?
        @Named("dataSourceFormulaCell")
        public var dataSourceFormulaCell: Google.Sheets.GridCoordinate?
        @Named("dataSourcePivotTableAnchorCell")
        public var dataSourcePivotTableAnchorCell: Google.Sheets.GridCoordinate?
        @Named("dataSourceTableAnchorCell")
        public var dataSourceTableAnchorCell: Google.Sheets.GridCoordinate?
        @Named("sheetId")
        public var sheetId: String?

        public init(
            chartId: Int32? = nil,
            dataSourceFormulaCell: Google.Sheets.GridCoordinate? = nil,
            dataSourcePivotTableAnchorCell: Google.Sheets.GridCoordinate? = nil,
            dataSourceTableAnchorCell: Google.Sheets.GridCoordinate? = nil,
            sheetId: String? = nil
        ) {
            self.chartId = chartId
            self.dataSourceFormulaCell = dataSourceFormulaCell
            self.dataSourcePivotTableAnchorCell = dataSourcePivotTableAnchorCell
            self.dataSourceTableAnchorCell = dataSourceTableAnchorCell
            self.sheetId = sheetId
        }
    }
}
