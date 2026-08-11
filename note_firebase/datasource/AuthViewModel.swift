//
//  AuthaenticationManager.swift
//  note_firebase
//
//  Created by Shubhangi on 06/08/26.
//

import Foundation
import SwiftUI
import Combine
import FirebaseCore
import FirebaseFirestore
import FirebaseAuth

class AuthViewModel : ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    
    @Published var isLoggedIn: Bool = false
    
    func createUser(email: String, password: String) async throws -> UserModel? {
        print("inside create user")
        do{
            let result = try await Auth.auth().createUser(withEmail: email, password: password)
             let firebaseUser = result.user
             print("inside create user \(firebaseUser.email ?? "no email") \(firebaseUser.uid) ")
             return UserModel(id: firebaseUser.uid, email: firebaseUser.email ?? "", name: firebaseUser.displayName ?? "")
             
        }catch{
            print("full error: \(error)")
            throw error
        }
        
   
    }
    
    func loginUser(email: String, password: String) async throws -> UserModel {
        print("inside login user viewmodel")
        do{
            let result = try await Auth.auth().signIn(withEmail: email, password: password)
            let firebaseUser = result.user
            
             print("inside login user \(firebaseUser.email ?? "no email") \(firebaseUser.uid) ")
             return UserModel(id: firebaseUser.uid, email: firebaseUser.email ?? "", name: firebaseUser.displayName ?? "")
        }catch{
            print("full error: \(error)")
            throw error
        }

       
    }
    
    func getCurrentUser() -> UserModel? {
        var user: User? = Auth.auth().currentUser
        if user == nil {
            return nil
        }
        return UserModel(id: user?.uid ?? "", email: user?.email ?? "", name: user?.displayName ?? "")
    }
    
    func logout() {
        try? Auth.auth().signOut()
    }
}
 
