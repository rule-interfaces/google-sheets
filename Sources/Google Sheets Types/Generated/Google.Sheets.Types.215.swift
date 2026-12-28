import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverlayPosition: Hashable, Sendable, JSON.Coded {
        @Named("anchorCell")
        public var anchorCell: Google.Sheets.GridCoordinate?
        @Named("heightPixels")
        public var heightPixels: Int32?
        @Named("offsetXPixels")
        public var offsetXPixels: Int32?
        @Named("offsetYPixels")
        public var offsetYPixels: Int32?
        @Named("widthPixels")
        public var widthPixels: Int32?

        public init(anchorCell: Google.Sheets.GridCoordinate? = nil, heightPixels: Int32? = nil, offsetXPixels: Int32? = nil, offsetYPixels: Int32? = nil, widthPixels: Int32? = nil) {
            self.anchorCell = anchorCell
            self.heightPixels = heightPixels
            self.offsetXPixels = offsetXPixels
            self.offsetYPixels = offsetYPixels
            self.widthPixels = widthPixels
        }
    }
}
