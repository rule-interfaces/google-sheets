import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataSourceParameter: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("namedRangeId")
        public var namedRangeId: String?
        public var range: Google.Sheets.GridRange?

        public init(name: String? = nil, namedRangeId: String? = nil, range: Google.Sheets.GridRange? = nil) {
            self.name = name
            self.namedRangeId = namedRangeId
            self.range = range
        }
    }
}
