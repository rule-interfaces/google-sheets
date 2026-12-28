import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChartHistogramRule: Hashable, Sendable, JSON.Coded {
        @Named("intervalSize")
        public var intervalSize: Double?
        @Named("maxValue")
        public var maxValue: Double?
        @Named("minValue")
        public var minValue: Double?

        public init(intervalSize: Double? = nil, maxValue: Double? = nil, minValue: Double? = nil) {
            self.intervalSize = intervalSize
            self.maxValue = maxValue
            self.minValue = minValue
        }
    }
}
