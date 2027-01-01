//
//  Display.swift
//  iCalculus
//
//  Created by Riyazuddin on 26/12/26.
//

import SwiftUI

struct Display: View {
    let state: CalculatorState

    var body: some View {
        Text(state.displayText)
            .font(.system(size: 68, weight: .light))
            .monospacedDigit()
            .foregroundStyle(state.isError ? Color.clearLabel : Color.primaryLabel)
            .lineLimit(1)
            .minimumScaleFactor(0.5)
            // When it still doesn't fit, keep the newest digits visible.
            .truncationMode(.head)
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity,
                alignment: .bottomTrailing
            )
            .padding(24)
    }
}

#Preview {
    Display(state: CalculatorState())
}
