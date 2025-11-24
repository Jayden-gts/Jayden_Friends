//
//  ContentView.swift
//  Jayden_Friends
//
//  Created by Jayden Seto on 2025-11-23.
//

import SwiftUI
import Foundation

struct ContentView: View {
    @StateObject private var viewModel = AddFriendViewModel()
    @State private var showAlert = false
    @State private var alertTitle: String?
    @State private var message: String = ""
    var body: some View {
        VStack {
            
            Form{
                Section{
                    TextField("Name", text: $viewModel.friendName)
                    TextField("Email", text: $viewModel.friendEmail)
                    TextField("City", text: $viewModel.friendCity)
                    TextField("Country", text: $viewModel.friendCountry)
                    TextField("Phone number", text: $viewModel.friendPhoneNumber).keyboardType(.phonePad)
                }
            }.frame(maxHeight: 300)
            
            Image(systemName: "person.circle")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
            Image(systemName: "heart.circle")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
            Spacer()
            Button("Add Friend"){
                if let error = firstValidationError() {
                    message = error
                } else {
                    message = ""
                    
                    Task{
                        do{
                            try await viewModel.addFriend()
                            viewModel.clearFields()
                            message = "Friend Added!"
                        } catch {
                            print("Add Friend Error: \(error.localizedDescription)")
                        }
                    }
                }
            }
            .buttonStyle(.borderedProminent)
            Text(message)
            
            }
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
        .navigationTitle(Text("Add A New Friend!"))
        
    }
    
    func firstValidationError() -> String? {
           viewModel.validateName() ??
           viewModel.validateEmail() ??
           viewModel.validateCity() ??
           viewModel.validateCountry() ??
           viewModel.validatePhoneNumber()
       }
    
}

#Preview {
    NavigationView{
        ContentView()
    }
}
