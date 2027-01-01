//
//  ContentView.swift
//  iCalculus
//
//  Created by Riyazuddin on 26/12/26.
//

import SwiftUI

struct ContentView: View {
    @State private var calculatorState = CalculatorState()

    private let keys: [Token] = [
        .seven, .eight, .nine, .divide,
        .four, .five, .six, .multiply,
        .one, .two, .three, .subtract,
        .clear, .zero, .equals, .add
    ]

    var body: some View {
        VStack(spacing: 0) {
            Display(state: calculatorState)
            LazyVGrid(
                columns: Array(
                    repeating: GridItem(.flexible(), spacing: 12),
                    count: 4
                ),
                spacing: 12
            ) {
                ForEach(keys, id: \.self) { key in
                    Key(symbol: key, onTap: calculatorState.process)
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 16)
        }
        .background(.screenBackground)
    }
}

#Preview("Light") {
    ContentView()
}

#Preview("Dark") {
    ContentView()
        .preferredColorScheme(.dark)
}
