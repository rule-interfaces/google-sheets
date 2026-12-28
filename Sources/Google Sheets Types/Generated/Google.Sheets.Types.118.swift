import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IterativeCalculationSettings: Hashable, Sendable, JSON.Coded {
        @Named("convergenceThreshold")
        public var convergenceThreshold: Double?
        @Named("maxIterations")
        public var maxIterations: Int32?

        public init(convergenceThreshold: Double? = nil, maxIterations: Int32? = nil) {
            self.convergenceThreshold = convergenceThreshold
            self.maxIterations = maxIterations
        }
    }
}
