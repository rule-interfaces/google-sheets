import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChartHistogramRule: Hashable, Sendable, JSON.Coded {
        @Named("intervalSize")
        public var intervalSize: Google.ProtocolBuffers.Floating?
        @Named("maxValue")
        public var maxValue: Google.ProtocolBuffers.Floating?
        @Named("minValue")
        public var minValue: Google.ProtocolBuffers.Floating?

        public init(intervalSize: Google.ProtocolBuffers.Floating? = nil, maxValue: Google.ProtocolBuffers.Floating? = nil, minValue: Google.ProtocolBuffers.Floating? = nil) {
            self.intervalSize = intervalSize
            self.maxValue = maxValue
            self.minValue = minValue
        }
    }
}
