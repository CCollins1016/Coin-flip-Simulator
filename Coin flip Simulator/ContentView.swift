//
//  ContentView.swift
//  Coin flip Simulator
//
//  Created by Christian Collins on 12/4/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            VStack {
                Text("Coin Flip Simulator")
                    .font(.largeTitle).bold()
                Image("pips 1")
                    .resizable()
                    .frame(width:200, height: 200)
                NavigationLink(destination: Flip_CoinView()) {
                    Text("Start Flipping")
                        .font(.title2).bold()
                        .padding()
                        .background(Color.blue.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

struct Flip_CoinView: View {
    @State private var result: String = ""
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Flip a Coin")
                .font(.largeTitle).bold()
            
            Text(result.isEmpty ? "Tap the button to flip" : result)
                .font(.title)
                .foregroundStyle(.secondary)
            
            Button("Flip") {
                result = Bool.random() ? "Heads" : "Tails"
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .navigationTitle("Flip Coin")
    }
}
