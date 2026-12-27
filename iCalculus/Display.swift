//
//  Display.swift
//  iCalculus
//
//  Created by Riyazuddin on 26/12/26.
//

import SwiftUI

struct Display: View{
    private var state: CalculatorState
    
    init(state: CalculatorState) {
        self.state = state
    }
    
    var body: some View {
        Text(state.isError ? "Error" : state.displayText)
            .font(.system(size: 68, weight: Font.Weight.light))
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity,
                alignment: .bottomTrailing
            )
            .padding(20)
            .background(.gray.opacity(0.1))
    }
}

#Preview {
    Display(state: CalculatorState())
}
