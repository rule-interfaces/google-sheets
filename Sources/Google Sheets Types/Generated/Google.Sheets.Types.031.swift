public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Color: Hashable, Sendable, JSON.Coded {
        public var alpha: Google.ProtocolBuffers.Floating?
        public var blue: Google.ProtocolBuffers.Floating?
        public var green: Google.ProtocolBuffers.Floating?
        public var red: Google.ProtocolBuffers.Floating?

        public init(
            alpha: Google.ProtocolBuffers.Floating? = nil,
            blue: Google.ProtocolBuffers.Floating? = nil,
            green: Google.ProtocolBuffers.Floating? = nil,
            red: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.alpha = alpha
            self.blue = blue
            self.green = green
            self.red = red
        }
    }
}
