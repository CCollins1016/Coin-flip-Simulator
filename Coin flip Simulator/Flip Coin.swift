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
        ZStack {
            Color.black.opacity(0.45)
                .ignoresSafeArea()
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
                        // Wait so the user sees the flip and then show the alert
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            let newValue = Int.random(in: 0...1)
                            let newText = newValue == 0 ? "Heads" : "Tails"
                            coinValue = newValue
                            resultText = newText
                            showResultAlert = true
                        }
                    }
                    .alert("Result", isPresented: $showResultAlert) {
                        Button("OK", role: .cancel) { }
                    } message: {
                        Text(resultText)
                    }
            }
            .padding()
            .navigationTitle("Flip Coin")
        }
    }
}
#Preview {
    Flip_CoinView()
}
