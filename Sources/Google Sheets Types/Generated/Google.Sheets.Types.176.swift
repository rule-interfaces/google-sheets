import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostAuthor: Hashable, Sendable, JSON.Coded {
        public var anonymous: Bool?
        @Named("displayName")
        public var displayName: String?
        public var me: Bool?
        public var user: String?

        public init(anonymous: Bool? = nil, displayName: String? = nil, me: Bool? = nil, user: String? = nil) {
            self.anonymous = anonymous
            self.displayName = displayName
            self.me = me
            self.user = user
        }
    }
}
