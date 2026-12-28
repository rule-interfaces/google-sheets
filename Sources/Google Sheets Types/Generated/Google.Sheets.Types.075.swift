import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsertCommentRequest: Hashable, Sendable, JSON.Coded {
        @Named("assigneeEmailAddress")
        public var assigneeEmailAddress: String?
        public var content: String?
        public var coordinate: Google.Sheets.GridCoordinate?

        public init(assigneeEmailAddress: String? = nil, content: String? = nil, coordinate: Google.Sheets.GridCoordinate? = nil) {
            self.assigneeEmailAddress = assigneeEmailAddress
            self.content = content
            self.coordinate = coordinate
        }
    }
}
