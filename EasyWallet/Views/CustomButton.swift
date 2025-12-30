//
//  CustomButton.swift
//  EasyWallet
//
//  Created by RatanakVisal on 30/12/25.
//

import SwiftUI

struct CustomButton: View {
    var label: String
    
    var body: some View {
        Text(label)
            .frame(width: 200, height: 50)
            .customGradientPrimary()
            .cornerRadius(20)
            .foregroundColor(.white)
            .fontWeight(.bold)
    }
}

#Preview {
    CustomButton(label: "Login")
}
