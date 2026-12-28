public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var uri: String?

        public init(uri: String? = nil) {
            self.uri = uri
        }
    }
}
