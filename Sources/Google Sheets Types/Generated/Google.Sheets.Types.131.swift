import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slicer: Hashable, Sendable, JSON.Coded {
        public var position: Google.Sheets.EmbeddedObjectPosition?
        @Named("slicerId")
        public var slicerId: Int32?
        public var spec: Google.Sheets.SlicerSpec?

        @inline(never)
        public init(position: Google.Sheets.EmbeddedObjectPosition? = nil, slicerId: Int32? = nil, spec: Google.Sheets.SlicerSpec? = nil) {
            self.position = position
            self.slicerId = slicerId
            self.spec = spec
        }
    }
}
