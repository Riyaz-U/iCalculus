//
//  TokenType.swift
//  iCalculus
//
//  Created by Riyazuddin on 27/12/26.
//

enum TokenType: Equatable {
    case number(value: Int)
    case operation(token: Token)
}

extension TokenType{
    func toString() -> String{
        switch self{
        case .number(let value): String(value)
        case .operation(let op): op.rawValue
        }
    }
    
    func getValueOrNil() -> Int? {
        switch self {
        case .number(let value): return value
        default: return nil
        }
    }
}

let priorityWiseOp: Array<Token> = [.subtract, .add, .multiply, .divide]
