//
//  ContentView.swift
//  EasyWallet
//
//  Created by RatanakVisal on 28/12/25.
//

import SwiftUI

struct EasyWalletTabView: View {
    var body: some View {
        TabView{
            HomeView()
                .tabItem{
                    Label("Home", systemImage: "house")
                }
            ScanView()
                .tabItem{
                    Label("Account", systemImage: "person")
                }
            SettingView()
                .tabItem{
                    Label("Order", systemImage: "bag")
                }
        }
    }
}

#Preview {
    EasyWalletTabView()
}
