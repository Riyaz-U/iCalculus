//
//  CalculatorStateTests.swift
//  iCalculusTests
//

import Testing
@testable import iCalculus

@MainActor
struct CalculatorStateTests {

    /// Presses each key in turn and returns what the display shows.
    private func display(after keys: String) throws -> String {
        let state = CalculatorState()
        for key in keys where key != " " {
            state.process(symbol: try #require(Token(rawValue: String(key))))
        }
        return state.displayText
    }

    @Test(arguments: [
        // Typing
        ("", "0"),
        ("12", "12"),
        ("007", "7"),
        ("12 + 7", "12 + 7"),
        ("2 + 0", "2 + 0"),
        ("1234567890123", "123456789012"),
        // Basic results
        ("12 + 7 =", "19"),
        ("5 − 5 =", "0"),
        ("3 − 5 =", "-2"),
        ("7 ÷ 2 =", "3.5"),
        ("1 ÷ 3 =", "0.333333333333"),
        ("1 ÷ 10 + 2 ÷ 10 =", "0.3"),
        // Order of operations
        ("2 + 3 × 4 =", "14"),
        ("10 − 6 ÷ 2 + 1 =", "8"),
        ("10 − 3 + 1 =", "8"),
        ("4 × 3 ÷ 2 =", "6"),
        ("8 ÷ 4 × 2 =", "4"),
        // Zero
        ("5 + 0 =", "5"),
        ("5 − 0 =", "5"),
        ("5 × 0 =", "0"),
        ("0 ÷ 5 =", "0"),
        ("3 − 5 = × 0 =", "0"),
        // Operators
        ("5 + × 3", "5 × 3"),
        ("5 + × 3 =", "15"),
        ("− 5 =", "-5"),
        ("2 + =", "2 +"),
        // After =
        ("2 + 3 = 7", "7"),
        ("2 + 3 = + 4 =", "9"),
        ("2 + 3 = =", "5"),
        // Clear
        ("12 + 7 C", "0"),
        ("12 + 7 C 5", "5"),
        // Errors
        ("5 ÷ 0 =", "Error"),
        ("0 ÷ 0 =", "Error"),
        ("5 ÷ 0 = =", "Error"),
        ("5 ÷ 0 = 7", "7"),
        ("5 ÷ 0 = C", "0"),
        // Long results
        ("999999999999 × 999999999999 =", "9.99999999998E23"),
        ("1 ÷ 999999999999 =", "1E-12")
    ])
    func display(keys: String, expected: String) throws {
        #expect(try display(after: keys) == expected)
    }

    @Test func hugeResultShowsErrorInsteadOfCrashing() throws {
        let keys = "999999999999" + String(repeating: "×999999999999", count: 30) + "="
        #expect(try display(after: keys) == "Error")
    }
}
