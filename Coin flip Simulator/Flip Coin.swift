//
//  Flip Coin.swift
//  Coin flip Simulator
//
//  Created by Christian Collins on 12/4/25.
//

import SwiftUI

struct Flip_Coin: View {
    @State private var coinValue = 0
    @State private var rotation = 0.0
    var body: some View {
        Text("Flip Coin")
            .font(.largeTitle).bold()
    }
}

#Preview {
    Flip_Coin()
}
