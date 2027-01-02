import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChartAxisViewWindowOptions: Hashable, Sendable, JSON.Coded {
        @Named("viewWindowMax")
        public var viewWindowMax: Google.ProtocolBuffers.Floating?
        @Named("viewWindowMin")
        public var viewWindowMin: Google.ProtocolBuffers.Floating?
        @Named("viewWindowMode")
        public var viewWindowMode: Google.Sheets.ChartAxisViewWindowOptions.ViewWindowMode?

        public init(
            viewWindowMax: Google.ProtocolBuffers.Floating? = nil,
            viewWindowMin: Google.ProtocolBuffers.Floating? = nil,
            viewWindowMode: Google.Sheets.ChartAxisViewWindowOptions.ViewWindowMode? = nil
        ) {
            self.viewWindowMax = viewWindowMax
            self.viewWindowMin = viewWindowMin
            self.viewWindowMode = viewWindowMode
        }
    }
}

extension Google.Sheets.ChartAxisViewWindowOptions.ViewWindowMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT_VIEW_WINDOW_MODE": .defaultViewWindowMode
            case "VIEW_WINDOW_MODE_UNSUPPORTED": .viewWindowModeUnsupported
            case "EXPLICIT": .explicit
            case "PRETTY": .pretty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .defaultViewWindowMode: "DEFAULT_VIEW_WINDOW_MODE"
        case .viewWindowModeUnsupported: "VIEW_WINDOW_MODE_UNSUPPORTED"
        case .explicit: "EXPLICIT"
        case .pretty: "PRETTY"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.ChartAxisViewWindowOptions {
    public enum ViewWindowMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case defaultViewWindowMode
        case viewWindowModeUnsupported
        case explicit
        case pretty
        case other(String)
    }
}
