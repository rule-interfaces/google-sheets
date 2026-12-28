import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteEmbeddedObjectRequest: Hashable, Sendable, JSON.Coded {
        @Named("objectId")
        public var objectId: Int32?

        public init(objectId: Int32? = nil) {
            self.objectId = objectId
        }
    }
}
