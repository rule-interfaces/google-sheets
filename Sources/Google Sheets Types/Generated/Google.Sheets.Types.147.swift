import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbeddedObjectPosition: Hashable, Sendable, JSON.Coded {
        @Named("newSheet")
        public var newSheet: Bool?
        @Named("overlayPosition")
        public var overlayPosition: Google.Sheets.OverlayPosition?
        @Named("sheetId")
        public var sheetId: Int32?

        public init(newSheet: Bool? = nil, overlayPosition: Google.Sheets.OverlayPosition? = nil, sheetId: Int32? = nil) {
            self.newSheet = newSheet
            self.overlayPosition = overlayPosition
            self.sheetId = sheetId
        }
    }
}
