import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDeveloperMetadataRequest: Hashable, Sendable, JSON.Coded {
        @Named("dataFilter")
        public var dataFilter: Google.Sheets.DataFilter?

        public init(dataFilter: Google.Sheets.DataFilter? = nil) {
            self.dataFilter = dataFilter
        }
    }
}
