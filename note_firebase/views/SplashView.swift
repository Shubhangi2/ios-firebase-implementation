//
//  SplashView.swift
//  note_firebase
//
//  Created by Shubhangi on 08/08/26.
//

import SwiftUI

struct SplashView: View {
    @StateObject var viewModel : AuthViewModel = AuthViewModel()
    @State var isNavigate: Bool = false
    @State var userModel: UserModel?
    
    var body: some View {
        NavigationStack{
            VStack{
                Text("Firebase")
                    .font(.largeTitle)
                    .foregroundColor(.blue)
                    .bold()
            }
        }
        .task {
            let user: UserModel? = viewModel.getCurrentUser();
            if(user == nil){
                print("inside task use ris nil")
                isNavigate = true
                    self.userModel = user
            }else {
                print("inside task user is not nil")
                isNavigate = true
                self.userModel = user
            }
        }
        .navigationDestination(isPresented: $isNavigate){
  
            if isNavigate, let userModel = userModel {
               
                HomeView(user: userModel, viewModel: viewModel)
            }else{
                
                LoginView(viewModel: viewModel)
            }
        }
    }
}

#Preview{
    SplashView()
}
