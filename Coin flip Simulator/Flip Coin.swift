//
//  Flip Coin.swift
//  Coin flip Simulator
//
//  Created by Christian Collins on 12/4/25.
//

import SwiftUI
struct Flip_CoinView: View {
    @State private var coinValue = 0
    @State private var rotation = 0.0
    @State private var showResultAlert = false
    @State private var resultText = ""
    var body: some View {
        VStack(spacing: 24) {
            Text("Flip The Coin")
                .font(.largeTitle).bold()
            Image(coinValue == 0 ? "pips 1" : "pips 2")
                .resizable()
                .scaledToFit()
                .frame(width: 200, height: 200)
                .rotation3DEffect(.degrees(rotation), axis: (x: 1, y: 1, z: 0))
                .onTapGesture {
                    withAnimation(.interpolatingSpring(stiffness: 10, damping: 2)) {
                        rotation += 360
                    }
                }
            }
        .padding()
        .navigationTitle("Flip Coin")
    }
}
#Preview {
    Flip_CoinView()
}
