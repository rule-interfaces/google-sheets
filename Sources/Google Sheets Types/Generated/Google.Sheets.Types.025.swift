import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperMetadataLocation: Hashable, Sendable, JSON.Coded {
        @Named("dimensionRange")
        public var dimensionRange: Google.Sheets.DimensionRange?
        @Named("locationType")
        public var locationType: Google.Sheets.DeveloperMetadataLocation.LocationType?
        @Named("sheetId")
        public var sheetId: Int32?
        public var spreadsheet: Bool?

        public init(dimensionRange: Google.Sheets.DimensionRange? = nil, locationType: Google.Sheets.DeveloperMetadataLocation.LocationType? = nil, sheetId: Int32? = nil, spreadsheet: Bool? = nil) {
            self.dimensionRange = dimensionRange
            self.locationType = locationType
            self.sheetId = sheetId
            self.spreadsheet = spreadsheet
        }
    }
}

extension Google.Sheets.DeveloperMetadataLocation.LocationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEVELOPER_METADATA_LOCATION_TYPE_UNSPECIFIED": .developerMetadataLocationTypeUnspecified
            case "ROW": .row
            case "COLUMN": .column
            case "SHEET": .sheet
            case "SPREADSHEET": .spreadsheet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .developerMetadataLocationTypeUnspecified: "DEVELOPER_METADATA_LOCATION_TYPE_UNSPECIFIED"
        case .row: "ROW"
        case .column: "COLUMN"
        case .sheet: "SHEET"
        case .spreadsheet: "SPREADSHEET"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DeveloperMetadataLocation {
    public enum LocationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case developerMetadataLocationTypeUnspecified
        case row
        case column
        case sheet
        case spreadsheet
        case other(String)
    }
}
