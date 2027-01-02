import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IterativeCalculationSettings: Hashable, Sendable, JSON.Coded {
        @Named("convergenceThreshold")
        public var convergenceThreshold: Google.ProtocolBuffers.Floating?
        @Named("maxIterations")
        public var maxIterations: Int32?

        public init(convergenceThreshold: Google.ProtocolBuffers.Floating? = nil, maxIterations: Int32? = nil) {
            self.convergenceThreshold = convergenceThreshold
            self.maxIterations = maxIterations
        }
    }
}
