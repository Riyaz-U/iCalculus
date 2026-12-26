//
//  Display.swift
//  iCalculus
//
//  Created by Riyazuddin on 26/12/26.
//

import SwiftUI

struct Display: View{
    private var memories: Array<Symbol> = []
    
    init(memories: Array<Symbol>) {
        self.memories = memories
    }
    
    var body: some View {
        Spacer()
        Text(memories.map({ symbol in symbol.rawValue }).joined(separator: " "))
            .font(.system(size: 60, weight: Font.Weight.semibold))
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
    Display(memories: [.eight, .add, .five])
}
