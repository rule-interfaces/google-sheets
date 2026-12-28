import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Sheets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BooleanCondition: Hashable, Sendable, JSON.Coded {
        @Named("allowMultipleSelections")
        public var allowMultipleSelections: Bool?
        public var type: Google.Sheets.BooleanCondition.TypeValue?
        public var values: [Google.Sheets.ConditionValue]?

        public init(allowMultipleSelections: Bool? = nil, type: Google.Sheets.BooleanCondition.TypeValue? = nil, values: [Google.Sheets.ConditionValue]? = nil) {
            self.allowMultipleSelections = allowMultipleSelections
            self.type = type
            self.values = values
        }
    }
}

extension Google.Sheets.BooleanCondition.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONDITION_TYPE_UNSPECIFIED": .conditionTypeUnspecified
            case "NUMBER_GREATER": .numberGreater
            case "NUMBER_GREATER_THAN_EQ": .numberGreaterThanEq
            case "NUMBER_LESS": .numberLess
            case "NUMBER_LESS_THAN_EQ": .numberLessThanEq
            case "NUMBER_EQ": .numberEq
            case "NUMBER_NOT_EQ": .numberNotEq
            case "NUMBER_BETWEEN": .numberBetween
            case "NUMBER_NOT_BETWEEN": .numberNotBetween
            case "TEXT_CONTAINS": .textContains
            case "TEXT_NOT_CONTAINS": .textNotContains
            case "TEXT_STARTS_WITH": .textStartsWith
            case "TEXT_ENDS_WITH": .textEndsWith
            case "TEXT_EQ": .textEq
            case "TEXT_IS_EMAIL": .textIsEmail
            case "TEXT_IS_URL": .textIsUrl
            case "DATE_EQ": .dateEq
            case "DATE_BEFORE": .dateBefore
            case "DATE_AFTER": .dateAfter
            case "DATE_ON_OR_BEFORE": .dateOnOrBefore
            case "DATE_ON_OR_AFTER": .dateOnOrAfter
            case "DATE_BETWEEN": .dateBetween
            case "DATE_NOT_BETWEEN": .dateNotBetween
            case "DATE_IS_VALID": .dateIsValid
            case "ONE_OF_RANGE": .oneOfRange
            case "ONE_OF_LIST": .oneOfList
            case "BLANK": .blank
            case "NOT_BLANK": .notBlank
            case "CUSTOM_FORMULA": .customFormula
            case "BOOLEAN": .boolean
            case "TEXT_NOT_EQ": .textNotEq
            case "DATE_NOT_EQ": .dateNotEq
            case "FILTER_EXPRESSION": .filterExpression
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conditionTypeUnspecified: "CONDITION_TYPE_UNSPECIFIED"
        case .numberGreater: "NUMBER_GREATER"
        case .numberGreaterThanEq: "NUMBER_GREATER_THAN_EQ"
        case .numberLess: "NUMBER_LESS"
        case .numberLessThanEq: "NUMBER_LESS_THAN_EQ"
        case .numberEq: "NUMBER_EQ"
        case .numberNotEq: "NUMBER_NOT_EQ"
        case .numberBetween: "NUMBER_BETWEEN"
        case .numberNotBetween: "NUMBER_NOT_BETWEEN"
        case .textContains: "TEXT_CONTAINS"
        case .textNotContains: "TEXT_NOT_CONTAINS"
        case .textStartsWith: "TEXT_STARTS_WITH"
        case .textEndsWith: "TEXT_ENDS_WITH"
        case .textEq: "TEXT_EQ"
        case .textIsEmail: "TEXT_IS_EMAIL"
        case .textIsUrl: "TEXT_IS_URL"
        case .dateEq: "DATE_EQ"
        case .dateBefore: "DATE_BEFORE"
        case .dateAfter: "DATE_AFTER"
        case .dateOnOrBefore: "DATE_ON_OR_BEFORE"
        case .dateOnOrAfter: "DATE_ON_OR_AFTER"
        case .dateBetween: "DATE_BETWEEN"
        case .dateNotBetween: "DATE_NOT_BETWEEN"
        case .dateIsValid: "DATE_IS_VALID"
        case .oneOfRange: "ONE_OF_RANGE"
        case .oneOfList: "ONE_OF_LIST"
        case .blank: "BLANK"
        case .notBlank: "NOT_BLANK"
        case .customFormula: "CUSTOM_FORMULA"
        case .boolean: "BOOLEAN"
        case .textNotEq: "TEXT_NOT_EQ"
        case .dateNotEq: "DATE_NOT_EQ"
        case .filterExpression: "FILTER_EXPRESSION"
        case .other(let value): value
        }
    }
}

extension Google.Sheets.BooleanCondition {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conditionTypeUnspecified
        case numberGreater
        case numberGreaterThanEq
        case numberLess
        case numberLessThanEq
        case numberEq
        case numberNotEq
        case numberBetween
        case numberNotBetween
        case textContains
        case textNotContains
        case textStartsWith
        case textEndsWith
        case textEq
        case textIsEmail
        case textIsUrl
        case dateEq
        case dateBefore
        case dateAfter
        case dateOnOrBefore
        case dateOnOrAfter
        case dateBetween
        case dateNotBetween
        case dateIsValid
        case oneOfRange
        case oneOfList
        case blank
        case notBlank
        case customFormula
        case boolean
        case textNotEq
        case dateNotEq
        case filterExpression
        case other(String)
    }
}
