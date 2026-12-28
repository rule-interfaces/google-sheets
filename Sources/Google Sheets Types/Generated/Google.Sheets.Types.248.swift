import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PivotGroupLimit: Hashable, Sendable, JSON.Coded {
        @Named("applyOrder")
        public var applyOrder: Int32?
        @Named("countLimit")
        public var countLimit: Int32?

        public init(applyOrder: Int32? = nil, countLimit: Int32? = nil) {
            self.applyOrder = applyOrder
            self.countLimit = countLimit
        }
    }
}
