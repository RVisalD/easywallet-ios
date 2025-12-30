//
//  LoginView.swift
//  EasyWallet
//
//  Created by RatanakVisal on 28/12/25.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject private var viewModel = LoginViewModel()
    
    var body: some View {
        NavigationView {
            GeometryReader { geometry in
                ZStack(alignment: .bottom) {
                    VStack {
                        Spacer()
                        VStack{
                            Text("EasyWallet")
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.white)
                                .frame(alignment: .center)
                            Text("An easy way to transfer your money")
                                .font(.system(size: 14))
                                .foregroundColor(.white.opacity(0.6))
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .leading, spacing: 5) {
                            Spacer()
                                .frame(height: 20)
                            
                            Text("Login")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.black)
                                .padding(.bottom, 5)
                            
                            Text("Welcome back to EasyWallet")
                                .font(.body)
                                .foregroundColor(.gray)
                                .padding(.bottom, 20)
                            
                            CustomTextField(
                                title: "Phone Number",
                                text: $viewModel.phoneNumber,
                                keyboardType: .phonePad
                            )
                            
                            CustomTextField(
                                title: "Password",
                                text: $viewModel.password,
                                isPassword: true
                            )
                            .padding(.vertical, 10)
                            
                            Button{
                                
                            } label: {
                                Text("Forgot Password?")
                                    .font(.system(size: 14))
                                    .foregroundColor(.blue)
                                    .frame(maxWidth: .infinity, alignment: .bottomTrailing)
                            }
                            
                            Button{
                                
                            } label: {
                                CustomButton(label: "Login")
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .center)
                            
                            Divider()
                            
                            Button{
                                
                            } label: {
                                Text("Create An Account")
                                    .font(.title3)
                                    .foregroundColor(.blue)
                                    .frame(maxWidth: .infinity, alignment: .center)
                            }

                        }
                        .frame(height: geometry.size.height * 0.7, alignment: .top)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(20)
                    }
                    .frame(height: .infinity, alignment: .top)
                }
                .customGradientPrimary()
                .ignoresSafeArea(edges: .bottom)
            }
        }
    }
}

#Preview {
    LoginView()
}
