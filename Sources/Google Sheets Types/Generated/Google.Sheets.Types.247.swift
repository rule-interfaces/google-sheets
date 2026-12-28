import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RichLinkProperties: Hashable, Sendable, JSON.Coded {
        @Named("mimeType")
        public var mimeType: String?
        public var uri: String?

        public init(mimeType: String? = nil, uri: String? = nil) {
            self.mimeType = mimeType
            self.uri = uri
        }
    }
}
