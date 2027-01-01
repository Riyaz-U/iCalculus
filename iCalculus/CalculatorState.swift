//
//  CalculatorState.swift
//  iCalculus
//
//  Created by Riyazuddin on 27/12/26.
//
import SwiftUI

@Observable
class CalculatorState {

    private var tokens: [TokenType] = [.number(value: 0)]
    private var isShowingResult = false
    private(set) var isError = false

    private let calculus = Calculus()
    private let logger = MyLogger()
    /// Typed numbers stay below this, which allows 12 digits.
    private let typingLimit = 1e12

    var displayText: String {
        if isError { return "Error" }
        return tokens.map { token in token.toString() }.joined(separator: " ")
    }

    func process(symbol: Token) {
        switch symbol {
        case .clear:
            reset()
        case .equals:
            showResult()
        case .add, .subtract, .multiply, .divide:
            addOperator(symbol)
        case .zero, .one, .two, .three, .four, .five, .six, .seven, .eight, .nine:
            if let digit = symbol.digit {
                addDigit(Double(digit))
            }
        }
    }

    private func reset() {
        tokens = [.number(value: 0)]
        isShowingResult = false
        isError = false
    }

    private func addDigit(_ digit: Double) {
        if isError || isShowingResult {
            reset()
        }
        guard let current = tokens.last?.number else {
            tokens.append(.number(value: digit))
            return
        }
        let newValue = current * 10 + digit
        if newValue < typingLimit {
            tokens[tokens.count - 1] = .number(value: newValue)
        }
    }

    private func addOperator(_ op: Token) {
        if isError {
            reset()
        }
        isShowingResult = false
        if tokens.last?.op != nil {
            // Two operators in a row: the last one wins.
            tokens.removeLast()
        }
        tokens.append(.operation(token: op))
    }

    private func showResult() {
        // Ignore = while the calculation is unfinished, such as "2 +".
        guard !isError, tokens.last?.number != nil else { return }

        do {
            tokens = [.number(value: try calculus.evaluate(tokens: tokens))]
            isShowingResult = true
        } catch {
            logger.debug(message: "Calculation failed: \(error)")
            isError = true
        }
    }
}
