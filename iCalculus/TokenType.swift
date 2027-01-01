//
//  TokenType.swift
//  iCalculus
//
//  Created by Riyazuddin on 27/12/26.
//

import Foundation

enum TokenType: Equatable {
    case number(value: Double)
    case operation(token: Token)
}

extension TokenType {
    var number: Double? {
        if case .number(let value) = self { return value }
        return nil
    }

    var op: Token? {
        if case .operation(let token) = self { return token }
        return nil
    }

    func toString() -> String {
        switch self {
        case .number(let value): return format(value)
        case .operation(let op): return op.rawValue
        }
    }

    private func format(_ value: Double) -> String {
        // Double has a negative zero, which would show as "-0".
        if value == 0 { return "0" }

        // A fixed locale keeps the digits the same as the ones on the keys.
        let style = FloatingPointFormatStyle<Double>(locale: Locale(identifier: "en_US_POSIX"))
            .grouping(.never)
            .precision(.significantDigits(1...12))

        let size = abs(value)
        let isTooLongToRead = size >= 1e12 || size < 1e-6
        return value.formatted(isTooLongToRead ? style.notation(.scientific) : style)
    }
}
