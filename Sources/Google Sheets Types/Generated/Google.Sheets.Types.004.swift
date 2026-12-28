import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SheetProperties: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceSheetProperties")
        public var dataSourceSheetProperties: Google.Sheets.DataSourceSheetProperties?
        @Named("gridProperties")
        public var gridProperties: Google.Sheets.GridProperties?
        public var hidden: Bool?
        public var index: Int32?
        @Named("rightToLeft")
        public var rightToLeft: Bool?
        @Named("sheetId")
        public var sheetId: Int32?
        @Named("sheetType")
        public var sheetType: Google.Sheets.SheetProperties.SheetType?
        @Named("tabColor")
        public var tabColor: Google.Sheets.Color?
        @Named("tabColorStyle")
        public var tabColorStyle: Google.Sheets.ColorStyle?
        public var title: String?

        public init(
            dataSourceSheetProperties: Google.Sheets.DataSourceSheetProperties? = nil,
            gridProperties: Google.Sheets.GridProperties? = nil,
            hidden: Bool? = nil,
            index: Int32? = nil,
            rightToLeft: Bool? = nil,
            sheetId: Int32? = nil,
            sheetType: Google.Sheets.SheetProperties.SheetType? = nil,
            tabColor: Google.Sheets.Color? = nil,
            tabColorStyle: Google.Sheets.ColorStyle? = nil,
            title: String? = nil
        ) {
            self.dataSourceSheetProperties = dataSourceSheetProperties
            self.gridProperties = gridProperties
            self.hidden = hidden
            self.index = index
            self.rightToLeft = rightToLeft
            self.sheetId = sheetId
            self.sheetType = sheetType
            self.tabColor = tabColor
            self.tabColorStyle = tabColorStyle
            self.title = title
        }
    }
}

extension Google.Sheets.SheetProperties.SheetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHEET_TYPE_UNSPECIFIED": .sheetTypeUnspecified
            case "GRID": .grid
            case "OBJECT": .object
            case "DATA_SOURCE": .dataSource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sheetTypeUnspecified: "SHEET_TYPE_UNSPECIFIED"
        case .grid: "GRID"
        case .object: "OBJECT"
        case .dataSource: "DATA_SOURCE"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.SheetProperties {
    public enum SheetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sheetTypeUnspecified
        case grid
        case object
        case dataSource
        case other(String)
    }
}
