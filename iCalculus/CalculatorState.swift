//
//  CalculatorState.swift
//  iCalculus
//
//  Created by Riyazuddin on 27/12/26.
//
import SwiftUI

@Observable
class CalculatorState{
    
    private var tokens: Array<Token> = [.zero]
    
    var mergedTokens: [TokenType] {
        print(tokens)
        var units: Array<TokenType> = []
        var temp = 0
        tokens.forEach{ token in
            if SymbolGroup.digits.symbols.contains(token){
                temp = temp * 10 + (Int(token.rawValue) ?? 0)
            } else if SymbolGroup.operators.symbols.contains(token){
                units.append(.number(value: temp))
                temp = 0
                units.append(.operation(token: token))
            }
        }
        if temp > 0 {
            units.append(.number(value: temp))
            temp = 0
        }
        return units
    }
    
    var displayText: String {
        return mergedTokens.map{ unit in unit.toString() }.joined(separator: " ")
    }
    
    private var answer: Int {
        var value = 0
        var currentOp: Token? = nil

        for unit in mergedTokens {
            switch unit {
            case .number(let number):
                if let op = currentOp {
                    value = calculate(num1: value, num2: number, op: op)
                    currentOp = nil
                } else {
                    value = number
                }
            case .operation(let token):
                currentOp = token
            }
        }

        return value
    }

    
    func calculate(num1: Int, num2: Int, op: Token) -> Int {
        if !SymbolGroup.operators.symbols.contains(op) {
            return 0
        }
        switch op{
        case .multiply: return num1 * num2
        case .add: return num1 + num2
        case .divide: return num1/num2
        case .subtract: return num1-num2
        default: return 0
        }
    }
    
    
    
    func process(symbol: Token){
        if symbol == .clear {
            tokens.removeAll()
        }
        if symbol == .equals {
            var temp: Array<Token> = []
            
            String(answer)
                .forEach{ tokenString in
                    temp.append(Token(rawValue: tokenString.lowercased()) ?? Token.clear)
                }
            
            tokens = temp
        }
        tokens.append(symbol)
    }
}
