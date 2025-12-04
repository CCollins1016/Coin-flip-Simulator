//
//  Flip Coin.swift
//  Coin flip Simulator
//
//  Created by Christian Collins on 12/4/25.
//

import SwiftUI
struct Flip_CoinView: View {
    @State private var result: String = ""
    var body: some View {
        VStack(spacing: 24) {
            Text("Flip a Coin")
                .font(.largeTitle).bold()
        
        }
        .padding()
        .navigationTitle("Flip Coin")
    }
}

#Preview {
    Flip_CoinView()
}

