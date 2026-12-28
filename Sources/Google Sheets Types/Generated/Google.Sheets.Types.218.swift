import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryQuerySpec: Hashable, Sendable, JSON.Coded {
        @Named("rawQuery")
        public var rawQuery: String?

        public init(rawQuery: String? = nil) {
            self.rawQuery = rawQuery
        }
    }
}
