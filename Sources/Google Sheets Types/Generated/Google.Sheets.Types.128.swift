import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbeddedImage: Hashable, Sendable, JSON.Coded {
        @Named("embeddedImageId")
        public var embeddedImageId: Int32?
        public var position: Google.Sheets.EmbeddedObjectPosition?

        public init(embeddedImageId: Int32? = nil, position: Google.Sheets.EmbeddedObjectPosition? = nil) {
            self.embeddedImageId = embeddedImageId
            self.position = position
        }
    }
}
