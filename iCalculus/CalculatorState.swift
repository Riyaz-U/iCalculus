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
    private var calc: Calculus = Calculus()
    private let logger = MyLogger()
    
    var mergedTokens: [TokenType] {
        var units: Array<TokenType> = []
        var temp: Int? = nil
        tokens.forEach{ token in
            if SymbolGroup.digits.symbols.contains(token){
                temp = (temp ?? 0) * 10 + (Int(token.rawValue) ?? 0)
            } else if SymbolGroup.operators.symbols.contains(token){
                units.append(.number(value: (temp ?? 0)))
                temp = nil
                units.append(.operation(token: token))
            }
        }
        if temp != nil {
            units.append(.number(value: temp ?? 0))
            temp = nil
        }
        return units
    }
    
    var displayText: String {
        return mergedTokens.map{ unit in unit.toString() }.joined(separator: " ")
    }
    
    var isError: Bool = false
    
    private var answer: Int {
        return calculate()
    }

    func calculate() -> Int {
        var value = 0
        do{
            logger.debug(message: mergedTokens.map{ token in token.toString() }.joined(separator: " "))
            let divRes = try calc.solve(tokens: mergedTokens, op: .divide)
            logger.debug(message: divRes.map{ token in token.toString() }.joined(separator: " "))
            let mulRes = try calc.solve(tokens: divRes, op: .multiply)
            logger.debug(message: mulRes.map{ token in token.toString() }.joined(separator: " "))
            let addRes = try calc.solve(tokens: mulRes, op: .add)
            logger.debug(message: addRes.map{ token in token.toString() }.joined(separator: " "))
            let subRes = try calc.solve(tokens: addRes, op: .subtract)
            value = subRes.first?.getValueOrNil() ?? 0
            logger.debug(message: subRes.map{ token in token.toString() }.joined(separator: " "))
        } catch {
            isError = true
        }
        return value
    }
    
    func splitBy(tokenTypes: ArraySlice<TokenType>, op: Token) -> [ArraySlice<TokenType>] {
        return tokenTypes.split(whereSeparator: { tokenType in
            switch tokenType{
            case .number: return false
            case .operation(let token): return token == op
            }
        })
    }
    
    func calculate(num1: Int, num2: Int, op: Token) throws -> Int {
        if !SymbolGroup.operators.symbols.contains(op) {
            return 0
        }
        switch op{
        case .multiply: return num1 * num2
        case .add: return num1 + num2
        case .divide: return if num2 > 0 { num1/num2 } else { throw CalculationError.divisionByZero }
        case .subtract: return num1-num2
        default: return 0
        }
    }
    
    
    
    func process(symbol: Token){
        if isError {
            tokens.removeAll()
            isError = false
        }
        if symbol == .clear {
            tokens.removeAll()
            tokens.append(.zero)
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
