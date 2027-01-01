//
//  Calculus.swift
//  iCalculus
//
//  Created by Riyazuddin on 30/12/26.
//

struct Calculus {
    /// Works out a full expression, such as 2 + 3 × 4.
    func evaluate(tokens: [TokenType]) throws -> Double {
        // × and ÷ share one priority, + and − share the next.
        let products = try solve(tokens: tokens, ops: [.multiply, .divide])
        let sums = try solve(tokens: products, ops: [.add, .subtract])

        guard sums.count == 1, let result = sums[0].number else {
            throw CalculationError.invalidExpression
        }
        guard result.isFinite else {
            throw CalculationError.overflow
        }
        return result
    }

    /// Applies the given operators from left to right and leaves all others in place.
    private func solve(tokens: [TokenType], ops: [Token]) throws -> [TokenType] {
        var tokens = tokens

        while let index = tokens.firstIndex(where: { token in
            guard let op = token.op else { return false }
            return ops.contains(op)
        }) {
            guard index > 0, index < tokens.count - 1,
                  let op = tokens[index].op,
                  let left = tokens[index - 1].number,
                  let right = tokens[index + 1].number else {
                throw CalculationError.invalidExpression
            }
            let result = try apply(op, left, right)
            tokens.replaceSubrange((index - 1)...(index + 1), with: [.number(value: result)])
        }
        return tokens
    }

    private func apply(_ op: Token, _ left: Double, _ right: Double) throws -> Double {
        switch op {
        case .add: return left + right
        case .subtract: return left - right
        case .multiply: return left * right
        case .divide:
            guard right != 0 else { throw CalculationError.divisionByZero }
            return left / right
        default: throw CalculationError.invalidExpression
        }
    }
}
