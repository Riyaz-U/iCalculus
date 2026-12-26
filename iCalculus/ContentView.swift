//
//  ContentView.swift
//  iCalculus
//
//  Created by Riyazuddin on 26/12/26.
//

import SwiftUI

struct ContentView: View {
    @State private var memories = [Symbol.zero]

    private func process(symbol: Symbol){
        if symbol == .c {
            self.memories.removeAll()
            self.memories.append(.zero)
            
        } else{
            self.memories.append(symbol)
        }
    }

    var body: some View {
        VStack {
            Display(memories: memories)
            LazyVGrid(
                columns: Array(
                    repeating: GridItem(.flexible(), spacing: 12),
                    count: 4
                ),
                alignment: .center,
                spacing: 12
            ) {
                Key(symbol: .seven, onTap: process)
                Key(symbol: .eight, onTap: process)
                Key(symbol: .nine, onTap: process)
                Key(symbol: .divide, onTap: process)
                Key(symbol: .four, onTap: process)
                Key(symbol: .five, onTap: process)
                Key(symbol: .six, onTap: process)
                Key(symbol: .multiply, onTap: process)
                Key(symbol: .one, onTap: process)
                Key(symbol: .two, onTap: process)
                Key(symbol: .three, onTap: process)
                Key(symbol: .subtract, onTap: process)
                Key(symbol: .c, onTap: process)
                Key(symbol: .zero, onTap: process)
                Key(symbol: .equals, onTap: process)
                Key(symbol: .add, onTap: process)
            }
            .padding(20)
            .background(.gray.opacity(0.1))
        }
    }
}

#Preview {
    ContentView()
}
