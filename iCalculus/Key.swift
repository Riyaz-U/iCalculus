//
//  Key.swift
//  iCalculus
//
//  Created by Riyazuddin on 26/12/26.
//

import SwiftUI

struct Key: View {
    let symbol: Token
    let onTap: (Token) -> Void

    var body: some View {
        Button {
            onTap(symbol)
        } label: {
            Text(symbol.rawValue)
        }
        .buttonStyle(KeyButtonStyle(symbol: symbol))
        .accessibilityLabel(symbol.spokenName)
    }
}

/// Draws a key, including how it looks while it is pressed.
struct KeyButtonStyle: ButtonStyle {
    let symbol: Token

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(getKeyFont(symbol: symbol))
            .foregroundStyle(getKeyColor(symbol: symbol))
            .frame(maxWidth: .infinity)
            .frame(height: 80)
            .background(getKeyBackground(symbol: symbol, isPressed: configuration.isPressed))
            .clipShape(.rect(cornerRadius: 22))
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeOut(duration: 0.08), value: configuration.isPressed)
    }
}

private func getKeyFont(symbol: Token) -> Font {
    switch symbol {
    case .equals: .system(size: 32, weight: .semibold)
    case .add, .subtract, .divide, .multiply: .system(size: 32, weight: .medium)
    case .clear: .system(size: 26, weight: .semibold)
    default: .system(size: 30, weight: .medium)
    }
}

private func getKeyBackground(symbol: Token, isPressed: Bool) -> Color {
    switch symbol {
    case .equals: isPressed ? .equalsPressed : .equalsFill
    case .add, .subtract, .divide, .multiply: isPressed ? .operatorPressed : .operatorFill
    case .clear: isPressed ? .clearPressed : .clearFill
    default: isPressed ? .digitPressed : .digitFill
    }
}

private func getKeyColor(symbol: Token) -> Color {
    switch symbol {
    case .equals: .white
    case .add, .subtract, .divide, .multiply: .operatorLabel
    case .clear: .clearLabel
    default: .primaryLabel
    }
}

#Preview {
    Key(symbol: .equals) { _ in }
}
