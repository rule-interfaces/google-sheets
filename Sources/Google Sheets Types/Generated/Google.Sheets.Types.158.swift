public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddSlicerResponse: Hashable, Sendable, JSON.Coded {
        public var slicer: Google.Sheets.Slicer?

        @inline(never)
        public init(slicer: Google.Sheets.Slicer? = nil) {
            self.slicer = slicer
        }
    }
}
