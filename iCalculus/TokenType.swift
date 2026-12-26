//
//  TokenType.swift
//  iCalculus
//
//  Created by Riyazuddin on 27/12/26.
//

enum TokenType{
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
}
