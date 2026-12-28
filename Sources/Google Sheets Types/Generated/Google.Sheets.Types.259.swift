import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaterfallChartCustomSubtotal: Hashable, Sendable, JSON.Coded {
        @Named("dataIsSubtotal")
        public var dataIsSubtotal: Bool?
        public var label: String?
        @Named("subtotalIndex")
        public var subtotalIndex: Int32?

        public init(dataIsSubtotal: Bool? = nil, label: String? = nil, subtotalIndex: Int32? = nil) {
            self.dataIsSubtotal = dataIsSubtotal
            self.label = label
            self.subtotalIndex = subtotalIndex
        }
    }
}
