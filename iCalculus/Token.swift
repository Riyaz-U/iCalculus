//
//  Symbol.swift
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
    
    var value: Int? {
        return Int(self.rawValue) // Returns 0-9 for digits, nil for operators
    }
}

enum SymbolGroup{
    case digits
    case operators
    case specials
    
    var symbols: [Token]{
        switch self{
        case .digits:
            return [
                .zero,
                .one,
                .two,
                .three,
                .four,
                .five,
                .six,
                .seven,
                .eight,
                .nine
            ]
        case .operators:
            return [.add, .subtract, .multiply, .divide]
        case .specials:
            return [.clear]
        }
    }
}

extension Token{
    func getSymbolGroup() -> SymbolGroup {
        return if SymbolGroup.digits.symbols.contains(self) {
            SymbolGroup.digits
        } else if SymbolGroup.operators.symbols.contains(self){
            SymbolGroup.operators
        } else if SymbolGroup.specials.symbols.contains(self){
            SymbolGroup.specials
        } else {
            SymbolGroup.specials
        }
    }
}
