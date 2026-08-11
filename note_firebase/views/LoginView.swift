//
//  LoginView.swift
//  note_firebase
//
//  Created by Shubhangi on 05/08/26.
//

import Foundation
import SwiftUI

struct LoginView: View {
    @ObservedObject var viewModel: AuthViewModel
    @State private var navigateToHome = false
    @State var errorStr : String = "";
    
   @State  var loggedInUser: UserModel?
    
    var body: some View {
        ZStack(){
            Image("blue_bg").resizable().edgesIgnoringSafeArea(.all)
            VStack(alignment: .center){
                Text("Login").font(.largeTitle).foregroundColor(.white).bold()

                TextField("Enter your email", text: $viewModel.email)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .autocapitalization(.none)
                    .keyboardType(.emailAddress)
                    .padding()
                
                TextField("Enter your password", text: $viewModel.password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .autocapitalization(.none)
                    .keyboardType(.emailAddress)
                    .padding()
                    
                Button( action: {
                
                    Task{
                        do{
                            let user = try await viewModel.createUser(email: viewModel.email, password: viewModel.password)
                          
                            await MainActor.run {
                                self.loggedInUser = user
                                self.navigateToHome = true
                                
                                        }
                        }catch {
                            print("error creating user: \(error.localizedDescription)")
                           await MainActor.run {
                               self.errorStr = error.localizedDescription
                            }
                        }
                        
                    }
                }){
                    Text("Register")
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(10)
                }
                .padding(.vertical, 20)
                Button( action: {
                   
                    Task{
                        do{
                            let user = try await viewModel.loginUser(email: viewModel.email, password: viewModel.password)
                            
                                await MainActor.run {
                                    
                                            self.loggedInUser = user
                                            self.navigateToHome = true
                                        }
                        }catch {
                            print("error creating user: \(error.localizedDescription)")
                  
                            await MainActor.run {
                                self.errorStr = error.localizedDescription
                             }
                        }
                        
                    }
                }){
                    Text("Login")
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(10)
                }
                .padding(.vertical, 20)
                
                if(!errorStr.isEmpty){
                    Text(errorStr).font(.default).foregroundColor(.red).bold().padding()
                }
            }
            .frame(maxWidth: .infinity, alignment: .top)
            .padding()
            
            
         
            
        }
        .navigationDestination(isPresented: $navigateToHome){
            if let loggedInUser = loggedInUser{
                HomeView(user: loggedInUser, viewModel: viewModel)
            }
        }
        
    }
}

#Preview {
    LoginView(viewModel: AuthViewModel())
}
