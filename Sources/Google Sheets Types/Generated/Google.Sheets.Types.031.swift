public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Color: Hashable, Sendable, JSON.Coded {
        public var alpha: Double?
        public var blue: Double?
        public var green: Double?
        public var red: Double?

        public init(alpha: Double? = nil, blue: Double? = nil, green: Double? = nil, red: Double? = nil) {
            self.alpha = alpha
            self.blue = blue
            self.green = green
            self.red = red
        }
    }
}
