import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshCancellationStatus: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: Google.Sheets.RefreshCancellationStatus.ErrorCode?
        public var state: Google.Sheets.RefreshCancellationStatus.State?

        public init(errorCode: Google.Sheets.RefreshCancellationStatus.ErrorCode? = nil, state: Google.Sheets.RefreshCancellationStatus.State? = nil) {
            self.errorCode = errorCode
            self.state = state
        }
    }
}

extension Google.Sheets.RefreshCancellationStatus.ErrorCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REFRESH_CANCELLATION_ERROR_CODE_UNSPECIFIED": .refreshCancellationErrorCodeUnspecified
            case "EXECUTION_NOT_FOUND": .executionNotFound
            case "CANCEL_PERMISSION_DENIED": .cancelPermissionDenied
            case "QUERY_EXECUTION_COMPLETED": .queryExecutionCompleted
            case "CONCURRENT_CANCELLATION": .concurrentCancellation
            case "CANCEL_OTHER_ERROR": .cancelOtherError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .refreshCancellationErrorCodeUnspecified: "REFRESH_CANCELLATION_ERROR_CODE_UNSPECIFIED"
        case .executionNotFound: "EXECUTION_NOT_FOUND"
        case .cancelPermissionDenied: "CANCEL_PERMISSION_DENIED"
        case .queryExecutionCompleted: "QUERY_EXECUTION_COMPLETED"
        case .concurrentCancellation: "CONCURRENT_CANCELLATION"
        case .cancelOtherError: "CANCEL_OTHER_ERROR"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.RefreshCancellationStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REFRESH_CANCELLATION_STATE_UNSPECIFIED": .refreshCancellationStateUnspecified
            case "CANCEL_SUCCEEDED": .cancelSucceeded
            case "CANCEL_FAILED": .cancelFailed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .refreshCancellationStateUnspecified: "REFRESH_CANCELLATION_STATE_UNSPECIFIED"
        case .cancelSucceeded: "CANCEL_SUCCEEDED"
        case .cancelFailed: "CANCEL_FAILED"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.RefreshCancellationStatus {
    public enum ErrorCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refreshCancellationErrorCodeUnspecified
        case executionNotFound
        case cancelPermissionDenied
        case queryExecutionCompleted
        case concurrentCancellation
        case cancelOtherError
        case other(String)
    }
}

extension Google.Sheets.RefreshCancellationStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case refreshCancellationStateUnspecified
        case cancelSucceeded
        case cancelFailed
        case other(String)
    }
}
