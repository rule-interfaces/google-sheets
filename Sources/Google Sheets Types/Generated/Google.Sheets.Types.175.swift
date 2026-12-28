public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEmbeddedObjectPositionResponse: Hashable, Sendable, JSON.Coded {
        public var position: Google.Sheets.EmbeddedObjectPosition?

        public init(position: Google.Sheets.EmbeddedObjectPosition? = nil) {
            self.position = position
        }
    }
}
