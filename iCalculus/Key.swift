//
//  Key.swift
//  iCalculus
//
//  Created by Riyazuddin on 26/12/26.
//

import SwiftUI

struct Key: View {
    private var symbol: Symbol
    private var onTap: (Symbol) -> Void
    
    init(
        symbol: Symbol,
        onTap: @escaping (Symbol) -> Void
    ) {
        self.symbol = symbol
        self.onTap = onTap
    }
    
    var body: some View {
        Button{
            onTap(symbol)
        } label: {
            Text(symbol.rawValue)
                .font(.system(size: 30, weight: .medium))
                .frame(maxWidth: .infinity)
                .frame(height: 80)
                .background(getKeyBackground(symbol: symbol))
                .clipShape(.rect(cornerRadius: 22.0 ))
                .foregroundStyle(getKeyColor(symbol: symbol))
        }
    }
}

func getKeyBackground(symbol: Symbol) -> Color {
    return switch symbol{
    case .one, .two, .three, .four, .five, .six, .seven, .eight, .nine, .zero: .white
    case .equals: .blue
    case .add, .subtract, .divide, .multiply: .blue.opacity(0.1)
    case .c: .red.opacity(0.1)
    }
}

func getKeyColor(symbol: Symbol) -> Color {
    return switch symbol{
    case .one, .two, .three, .four, .five, .six, .seven, .eight, .nine, .zero: .black
    case .equals: .white
    case .add, .subtract, .divide, .multiply: .indigo
    case .c: .red
    }
}

#Preview {
    Key(symbol: .equals){ value in
        
    }
}
