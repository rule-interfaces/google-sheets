import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoResizeDimensionsRequest: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceSheetDimensions")
        public var dataSourceSheetDimensions: Google.Sheets.DataSourceSheetDimensionRange?
        public var dimensions: Google.Sheets.DimensionRange?

        public init(dataSourceSheetDimensions: Google.Sheets.DataSourceSheetDimensionRange? = nil, dimensions: Google.Sheets.DimensionRange? = nil) {
            self.dataSourceSheetDimensions = dataSourceSheetDimensions
            self.dimensions = dimensions
        }
    }
}
