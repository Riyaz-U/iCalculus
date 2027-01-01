//
//  Token.swift
//  iCalculus
//
//  Created by Riyazuddin on 26/12/26.
//

enum Token: String {
    case clear = "C",
         one = "1",
         two = "2",
         three = "3",
         four = "4",
         five = "5",
         six = "6",
         seven = "7",
         eight = "8",
         nine = "9",
         zero = "0",
         equals = "=",
         divide = "÷",
         multiply = "×",
         add = "+",
         subtract = "−"
    
    /// 0-9 for digit keys, nil for every other key.
    var digit: Int? {
        return Int(rawValue)
    }

    /// What VoiceOver reads for this key.
    var spokenName: String {
        switch self {
        case .clear: return "Clear"
        case .equals: return "Equals"
        case .divide: return "Divide"
        case .multiply: return "Multiply"
        case .add: return "Add"
        case .subtract: return "Subtract"
        default: return rawValue
        }
    }
}
