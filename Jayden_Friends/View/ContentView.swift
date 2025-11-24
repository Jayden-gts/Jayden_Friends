//
//  ContentView.swift
//  Jayden_Friends
//
//  Created by Jayden Seto on 2025-11-23.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            TextField("Name", text: .constant(""))
            TextField("Country", text: .constant(""))
            TextField("City", text: .constant(""))
            TextField("Phone number", text: .constant("")).keyboardType(.phonePad)
            
        }
        .navigationTitle(Text("Add new friend"))
        .padding()
    }
}

#Preview {
    ContentView()
}
