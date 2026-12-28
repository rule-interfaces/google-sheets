import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DimensionProperties: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceColumnReference")
        public var dataSourceColumnReference: Google.Sheets.DataSourceColumnReference?
        @Named("developerMetadata")
        public var developerMetadata: [Google.Sheets.DeveloperMetadata]?
        @Named("hiddenByFilter")
        public var hiddenByFilter: Bool?
        @Named("hiddenByUser")
        public var hiddenByUser: Bool?
        @Named("pixelSize")
        public var pixelSize: Int32?

        public init(
            dataSourceColumnReference: Google.Sheets.DataSourceColumnReference? = nil,
            developerMetadata: [Google.Sheets.DeveloperMetadata]? = nil,
            hiddenByFilter: Bool? = nil,
            hiddenByUser: Bool? = nil,
            pixelSize: Int32? = nil
        ) {
            self.dataSourceColumnReference = dataSourceColumnReference
            self.developerMetadata = developerMetadata
            self.hiddenByFilter = hiddenByFilter
            self.hiddenByUser = hiddenByUser
            self.pixelSize = pixelSize
        }
    }
}
