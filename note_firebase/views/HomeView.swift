//
//  HomeView.swift
//  note_firebase
//
//  Created by Shubhangi on 05/08/26.
//

import Foundation
import SwiftUI


struct HomeView: View {
    var user: UserModel;
    @ObservedObject var viewModel : AuthViewModel;
    @State var isNavigateToLogin : Bool = false;

    
    var body: some View {
        NavigationStack{
            VStack(){
                Text("hello home screen").padding()
                Text("\(user.id)  i am id").font(.default).bold().padding()
                Text("\(user.email) i am email").font(.default).bold().padding()
                
                Button(action : {
                    isNavigateToLogin = true
                    viewModel.logout()
                    
                }){
                    Text("lgoout user")
                }
                
                
                
            }
        }
        .navigationDestination(isPresented: $isNavigateToLogin ){
           
            LoginView(viewModel: viewModel)
        }
    }
        
    
}

#Preview{
    HomeView(user : UserModel(id: "123", email: "a@gmail.com", name: "shubhagi"), viewModel: AuthViewModel())
}
