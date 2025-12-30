//
//  LoginViewModel.swift
//  EasyWallet
//
//  Created by RatanakVisal on 29/12/25.
//

import Foundation
import Combine

final class LoginViewModel: ObservableObject{
    @Published var phoneNumber: String = ""
    @Published var password: String = ""
}
