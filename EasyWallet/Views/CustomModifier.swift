//
//  CustomModifier.swift
//  EasyWallet
//
//  Created by RatanakVisal on 30/12/25.
//

import SwiftUI

struct CustomGradientPrimary: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                LinearGradient(
                    colors: [Color.blue, Color.cyan],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
    }
}

extension View {
    func customGradientPrimary() -> some View {
        modifier(CustomGradientPrimary())
    }
}
