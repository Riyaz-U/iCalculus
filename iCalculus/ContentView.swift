//
//  ContentView.swift
//  iCalculus
//
//  Created by Riyazuddin on 26/12/26.
//

import SwiftUI

struct ContentView: View {
    @State private var calculatorState = CalculatorState()

    var body: some View {
        VStack {
            Display(state: calculatorState)
            LazyVGrid(
                columns: Array(
                    repeating: GridItem(.flexible(), spacing: 12),
                    count: 4
                ),
                alignment: .center,
                spacing: 12
            ) {
                Key(symbol: .seven, onTap: calculatorState.process)
                Key(symbol: .eight, onTap: calculatorState.process)
                Key(symbol: .nine, onTap: calculatorState.process)
                Key(symbol: .divide, onTap: calculatorState.process)
                Key(symbol: .four, onTap: calculatorState.process)
                Key(symbol: .five, onTap: calculatorState.process)
                Key(symbol: .six, onTap: calculatorState.process)
                Key(symbol: .multiply, onTap: calculatorState.process)
                Key(symbol: .one, onTap: calculatorState.process)
                Key(symbol: .two, onTap: calculatorState.process)
                Key(symbol: .three, onTap: calculatorState.process)
                Key(symbol: .subtract, onTap: calculatorState.process)
                Key(symbol: .clear, onTap: calculatorState.process)
                Key(symbol: .zero, onTap: calculatorState.process)
                Key(symbol: .equals, onTap: calculatorState.process)
                Key(symbol: .add, onTap: calculatorState.process)
            }
            .padding(20)
            .background(.gray.opacity(0.1))
        }
    }
}

#Preview {
    ContentView()
}
