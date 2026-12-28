import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaterfallChartColumnStyle: Hashable, Sendable, JSON.Coded {
        public var color: Google.Sheets.Color?
        @Named("colorStyle")
        public var colorStyle: Google.Sheets.ColorStyle?
        public var label: String?

        public init(color: Google.Sheets.Color? = nil, colorStyle: Google.Sheets.ColorStyle? = nil, label: String? = nil) {
            self.color = color
            self.colorStyle = colorStyle
            self.label = label
        }
    }
}
