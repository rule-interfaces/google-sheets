public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PointStyle: Hashable, Sendable, JSON.Coded {
        public var shape: Google.Sheets.PointStyle.Shape?
        public var size: Google.ProtocolBuffers.Floating?

        public init(shape: Google.Sheets.PointStyle.Shape? = nil, size: Google.ProtocolBuffers.Floating? = nil) {
            self.shape = shape
            self.size = size
        }
    }
}

extension Google.Sheets.PointStyle.Shape {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POINT_SHAPE_UNSPECIFIED": .pointShapeUnspecified
            case "CIRCLE": .circle
            case "DIAMOND": .diamond
            case "HEXAGON": .hexagon
            case "PENTAGON": .pentagon
            case "SQUARE": .square
            case "STAR": .star
            case "TRIANGLE": .triangle
            case "X_MARK": .xMark
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pointShapeUnspecified: "POINT_SHAPE_UNSPECIFIED"
        case .circle: "CIRCLE"
        case .diamond: "DIAMOND"
        case .hexagon: "HEXAGON"
        case .pentagon: "PENTAGON"
        case .square: "SQUARE"
        case .star: "STAR"
        case .triangle: "TRIANGLE"
        case .xMark: "X_MARK"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.PointStyle {
    public enum Shape: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointShapeUnspecified
        case circle
        case diamond
        case hexagon
        case pentagon
        case square
        case star
        case triangle
        case xMark
        case other(String)
    }
}
