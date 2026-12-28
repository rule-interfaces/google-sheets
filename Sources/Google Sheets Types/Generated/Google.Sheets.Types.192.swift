public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GradientRule: Hashable, Sendable, JSON.Coded {
        public var maxpoint: Google.Sheets.InterpolationPoint?
        public var midpoint: Google.Sheets.InterpolationPoint?
        public var minpoint: Google.Sheets.InterpolationPoint?

        public init(maxpoint: Google.Sheets.InterpolationPoint? = nil, midpoint: Google.Sheets.InterpolationPoint? = nil, minpoint: Google.Sheets.InterpolationPoint? = nil) {
            self.maxpoint = maxpoint
            self.midpoint = midpoint
            self.minpoint = minpoint
        }
    }
}
