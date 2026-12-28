public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataExecutionStatus: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: Google.Sheets.DataExecutionStatus.ErrorCode?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("lastRefreshTime")
        public var lastRefreshTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Google.Sheets.DataExecutionStatus.State?

        public init(
            errorCode: Google.Sheets.DataExecutionStatus.ErrorCode? = nil,
            errorMessage: String? = nil,
            lastRefreshTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Google.Sheets.DataExecutionStatus.State? = nil
        ) {
            self.errorCode = errorCode
            self.errorMessage = errorMessage
            self.lastRefreshTime = lastRefreshTime
            self.state = state
        }
    }
}

extension Google.Sheets.DataExecutionStatus.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_EXECUTION_ERROR_CODE_UNSPECIFIED": .dataExecutionErrorCodeUnspecified
            case "TIMED_OUT": .timedOut
            case "TOO_MANY_ROWS": .tooManyRows
            case "TOO_MANY_COLUMNS": .tooManyColumns
            case "TOO_MANY_CELLS": .tooManyCells
            case "ENGINE": .engine
            case "PARAMETER_INVALID": .parameterInvalid
            case "UNSUPPORTED_DATA_TYPE": .unsupportedDataType
            case "DUPLICATE_COLUMN_NAMES": .duplicateColumnNames
            case "INTERRUPTED": .interrupted
            case "CONCURRENT_QUERY": .concurrentQuery
            case "OTHER": .other
            case "TOO_MANY_CHARS_PER_CELL": .tooManyCharsPerCell
            case "DATA_NOT_FOUND": .dataNotFound
            case "PERMISSION_DENIED": .permissionDenied
            case "MISSING_COLUMN_ALIAS": .missingColumnAlias
            case "OBJECT_NOT_FOUND": .objectNotFound
            case "OBJECT_IN_ERROR_STATE": .objectInErrorState
            case "OBJECT_SPEC_INVALID": .objectSpecInvalid
            case "DATA_EXECUTION_CANCELLED": .dataExecutionCancelled
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataExecutionErrorCodeUnspecified: "DATA_EXECUTION_ERROR_CODE_UNSPECIFIED"
        case .timedOut: "TIMED_OUT"
        case .tooManyRows: "TOO_MANY_ROWS"
        case .tooManyColumns: "TOO_MANY_COLUMNS"
        case .tooManyCells: "TOO_MANY_CELLS"
        case .engine: "ENGINE"
        case .parameterInvalid: "PARAMETER_INVALID"
        case .unsupportedDataType: "UNSUPPORTED_DATA_TYPE"
        case .duplicateColumnNames: "DUPLICATE_COLUMN_NAMES"
        case .interrupted: "INTERRUPTED"
        case .concurrentQuery: "CONCURRENT_QUERY"
        case .other: "OTHER"
        case .tooManyCharsPerCell: "TOO_MANY_CHARS_PER_CELL"
        case .dataNotFound: "DATA_NOT_FOUND"
        case .permissionDenied: "PERMISSION_DENIED"
        case .missingColumnAlias: "MISSING_COLUMN_ALIAS"
        case .objectNotFound: "OBJECT_NOT_FOUND"
        case .objectInErrorState: "OBJECT_IN_ERROR_STATE"
        case .objectSpecInvalid: "OBJECT_SPEC_INVALID"
        case .dataExecutionCancelled: "DATA_EXECUTION_CANCELLED"
        case .otherValue(let value): value
        }
    }
}

extension Google.Sheets.DataExecutionStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_EXECUTION_STATE_UNSPECIFIED": .dataExecutionStateUnspecified
            case "NOT_STARTED": .notStarted
            case "RUNNING": .running
            case "CANCELLING": .cancelling
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataExecutionStateUnspecified: "DATA_EXECUTION_STATE_UNSPECIFIED"
        case .notStarted: "NOT_STARTED"
        case .running: "RUNNING"
        case .cancelling: "CANCELLING"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.DataExecutionStatus {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataExecutionErrorCodeUnspecified
        case timedOut
        case tooManyRows
        case tooManyColumns
        case tooManyCells
        case engine
        case parameterInvalid
        case unsupportedDataType
        case duplicateColumnNames
        case interrupted
        case concurrentQuery
        case other
        case tooManyCharsPerCell
        case dataNotFound
        case permissionDenied
        case missingColumnAlias
        case objectNotFound
        case objectInErrorState
        case objectSpecInvalid
        case dataExecutionCancelled
        case otherValue(String)
    }
}

extension Google.Sheets.DataExecutionStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataExecutionStateUnspecified
        case notStarted
        case running
        case cancelling
        case succeeded
        case failed
        case other(String)
    }
}
