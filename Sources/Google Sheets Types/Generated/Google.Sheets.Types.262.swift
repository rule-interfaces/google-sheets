public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HistogramRule: Hashable, Sendable, JSON.Coded {
        public var end: Google.ProtocolBuffers.Floating?
        public var interval: Google.ProtocolBuffers.Floating?
        public var start: Google.ProtocolBuffers.Floating?

        public init(end: Google.ProtocolBuffers.Floating? = nil, interval: Google.ProtocolBuffers.Floating? = nil, start: Google.ProtocolBuffers.Floating? = nil) {
            self.end = end
            self.interval = interval
            self.start = start
        }
    }
}
