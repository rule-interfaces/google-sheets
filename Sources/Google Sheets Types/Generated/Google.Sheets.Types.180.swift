import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LookerDataSourceSpec: Hashable, Sendable, JSON.Coded {
        public var explore: String?
        @Named("instanceUri")
        public var instanceUri: String?
        public var model: String?

        public init(explore: String? = nil, instanceUri: String? = nil, model: String? = nil) {
            self.explore = explore
            self.instanceUri = instanceUri
            self.model = model
        }
    }
}
