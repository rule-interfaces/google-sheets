import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeveloperMetadata: Hashable, Sendable, JSON.Coded {
        public var location: Google.Sheets.DeveloperMetadataLocation?
        @Named("metadataId")
        public var metadataId: Int32?
        @Named("metadataKey")
        public var metadataKey: String?
        @Named("metadataValue")
        public var metadataValue: String?
        public var visibility: Google.Sheets.DeveloperMetadata.Visibility?

        public init(
            location: Google.Sheets.DeveloperMetadataLocation? = nil,
            metadataId: Int32? = nil,
            metadataKey: String? = nil,
            metadataValue: String? = nil,
            visibility: Google.Sheets.DeveloperMetadata.Visibility? = nil
        ) {
            self.location = location
            self.metadataId = metadataId
            self.metadataKey = metadataKey
            self.metadataValue = metadataValue
            self.visibility = visibility
        }
    }
}

extension Google.Sheets.DeveloperMetadata.Visibility {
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

extension Google.Sheets.DeveloperMetadata {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case developerMetadataVisibilityUnspecified
        case document
        case project
        case other(String)
    }
}
