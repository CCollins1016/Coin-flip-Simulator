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
            ZStack {
                Color.black.opacity(0.45)
                    .ignoresSafeArea()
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
}

#Preview {
    ContentView()
}
