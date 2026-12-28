public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextRotation: Hashable, Sendable, JSON.Coded {
        public var angle: Int32?
        public var vertical: Bool?

        public init(angle: Int32? = nil, vertical: Bool? = nil) {
            self.angle = angle
            self.vertical = vertical
        }
    }
}
