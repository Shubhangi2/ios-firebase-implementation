//
//  AuthaenticationManager.swift
//  note_firebase
//
//  Created by Shubhangi on 06/08/26.
//

import Foundation
import SwiftUI
import Combine

class AuthaenticationManager : ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    
    @Published var isLoggedIn: Bool = false
    
  
}
