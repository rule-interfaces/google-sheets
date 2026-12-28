import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperMetadataLookup: Hashable, Sendable, JSON.Coded {
        @Named("locationMatchingStrategy")
        public var locationMatchingStrategy: Google.Sheets.DeveloperMetadataLookup.LocationMatchingStrategy?
        @Named("locationType")
        public var locationType: Google.Sheets.DeveloperMetadataLookup.LocationType?
        @Named("metadataId")
        public var metadataId: Int32?
        @Named("metadataKey")
        public var metadataKey: String?
        @Named("metadataLocation")
        public var metadataLocation: Google.Sheets.DeveloperMetadataLocation?
        @Named("metadataValue")
        public var metadataValue: String?
        public var visibility: Google.Sheets.DeveloperMetadataLookup.Visibility?

        public init(
            locationMatchingStrategy: Google.Sheets.DeveloperMetadataLookup.LocationMatchingStrategy? = nil,
            locationType: Google.Sheets.DeveloperMetadataLookup.LocationType? = nil,
            metadataId: Int32? = nil,
            metadataKey: String? = nil,
            metadataLocation: Google.Sheets.DeveloperMetadataLocation? = nil,
            metadataValue: String? = nil,
            visibility: Google.Sheets.DeveloperMetadataLookup.Visibility? = nil
        ) {
            self.locationMatchingStrategy = locationMatchingStrategy
            self.locationType = locationType
            self.metadataId = metadataId
            self.metadataKey = metadataKey
            self.metadataLocation = metadataLocation
            self.metadataValue = metadataValue
            self.visibility = visibility
        }
    }
}

extension Google.Sheets.DeveloperMetadataLookup.LocationMatchingStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEVELOPER_METADATA_LOCATION_MATCHING_STRATEGY_UNSPECIFIED": .developerMetadataLocationMatchingStrategyUnspecified
            case "EXACT_LOCATION": .exactLocation
            case "INTERSECTING_LOCATION": .intersectingLocation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .developerMetadataLocationMatchingStrategyUnspecified: "DEVELOPER_METADATA_LOCATION_MATCHING_STRATEGY_UNSPECIFIED"
        case .exactLocation: "EXACT_LOCATION"
        case .intersectingLocation: "INTERSECTING_LOCATION"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DeveloperMetadataLookup.LocationType {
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

extension Google.Sheets.DeveloperMetadataLookup.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEVELOPER_METADATA_VISIBILITY_UNSPECIFIED": .developerMetadataVisibilityUnspecified
            case "DOCUMENT": .document
            case "PROJECT": .project
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .developerMetadataVisibilityUnspecified: "DEVELOPER_METADATA_VISIBILITY_UNSPECIFIED"
        case .document: "DOCUMENT"
        case .project: "PROJECT"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DeveloperMetadataLookup {
    public enum LocationMatchingStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case developerMetadataLocationMatchingStrategyUnspecified
        case exactLocation
        case intersectingLocation
        case other(String)
    }
}

extension Google.Sheets.DeveloperMetadataLookup {
    public enum LocationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case developerMetadataLocationTypeUnspecified
        case row
        case column
        case sheet
        case spreadsheet
        case other(String)
    }
}

extension Google.Sheets.DeveloperMetadataLookup {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case developerMetadataVisibilityUnspecified
        case document
        case project
        case other(String)
    }
}
