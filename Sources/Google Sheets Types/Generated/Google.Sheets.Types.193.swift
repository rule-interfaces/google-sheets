import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Editors: Hashable, Sendable, JSON.Coded {
        @Named("domainUsersCanEdit")
        public var domainUsersCanEdit: Bool?
        public var groups: [String]?
        public var users: [String]?

        public init(domainUsersCanEdit: Bool? = nil, groups: [String]? = nil, users: [String]? = nil) {
            self.domainUsersCanEdit = domainUsersCanEdit
            self.groups = groups
            self.users = users
        }
    }
}
