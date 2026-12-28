public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Padding: Hashable, Sendable, JSON.Coded {
        public var bottom: Int32?
        public var left: Int32?
        public var right: Int32?
        public var top: Int32?

        public init(bottom: Int32? = nil, left: Int32? = nil, right: Int32? = nil, top: Int32? = nil) {
            self.bottom = bottom
            self.left = left
            self.right = right
            self.top = top
        }
    }
}
