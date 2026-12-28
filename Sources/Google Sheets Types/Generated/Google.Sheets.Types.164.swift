import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDimensionGroupResponse: Hashable, Sendable, JSON.Coded {
        @Named("dimensionGroups")
        public var dimensionGroups: [Google.Sheets.DimensionGroup]?

        public init(dimensionGroups: [Google.Sheets.DimensionGroup]? = nil) {
            self.dimensionGroups = dimensionGroups
        }
    }
}
