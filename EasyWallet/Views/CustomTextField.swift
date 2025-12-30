//
//  CustomTextField.swift
//  EasyWallet
//
//  Created by RatanakVisal on 29/12/25.
//

import SwiftUI

struct CustomTextField: View {
    
    let title: String
    @Binding var text: String
    
    var keyboardType: UIKeyboardType = .default
    var isPassword: Bool = false
    
    @State private var isHidden: Bool = true
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 16))
                .fontWeight(.bold)
                .foregroundColor(.secondary)
            
            HStack {
                Group {
                    if isPassword && isHidden {
                        SecureField(title, text: $text)
                    } else {
                        TextField(title, text: $text)
                    }
                }
                .keyboardType(keyboardType)
                
                if isPassword {
                    Button {
                        isHidden.toggle()
                    } label: {
                        Image(systemName: isHidden ? "eye.slash" : "eye")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding(12)
            .background(Color(.systemBackground))
            .cornerRadius(10)
            .shadow(
                color: Color.black.opacity(0.08),
                radius: 6,
                x: 0,
                y: 3
            )
        }
    }
}
