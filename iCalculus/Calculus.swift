//
//  Stack.swift
//  iCalculus
//
//  Created by Riyazuddin on 30/12/26.
//

struct Calculus{
    func solve(tokens: Array<TokenType>, op: Token) throws -> Array<TokenType> {
        var mutableTokens = tokens
        while mutableTokens.contains(where: { element in return element == TokenType.operation(token: op) }) {
            if let opIndex: Int = mutableTokens.firstIndex(of: TokenType.operation(token: op)),
               opIndex > 0,
               opIndex < tokens.count - 1 {
                guard let leftOperand = mutableTokens[opIndex - 1].getValueOrNil(),
                      let rightOperand = mutableTokens[opIndex + 1].getValueOrNil(),
                        rightOperand != 0 else {
                        print("Invalid expression or division by zero")
                        break
                }
                    
                let result: Int = switch op {
                case .divide: leftOperand/rightOperand
                case .multiply: leftOperand*rightOperand
                case .add: leftOperand+rightOperand
                case .subtract: leftOperand-rightOperand
                default: throw CalculationError.invalidExpression
                }
                mutableTokens.replaceSubrange((opIndex-1)...(opIndex+1), with: [TokenType.number(value: result)])
            }
        }
        return mutableTokens
    }
}
