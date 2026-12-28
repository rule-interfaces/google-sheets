import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Drawing: Hashable, Sendable, JSON.Coded {
        @Named("drawingId")
        public var drawingId: Int32?
        public var position: Google.Sheets.EmbeddedObjectPosition?

        public init(drawingId: Int32? = nil, position: Google.Sheets.EmbeddedObjectPosition? = nil) {
            self.drawingId = drawingId
            self.position = position
        }
    }
}
