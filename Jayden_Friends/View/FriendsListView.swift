//
//  FriendsListView.swift
//  Jayden_Friends
//
//  Created by Jayden Seto on 2025-11-23.
//

import SwiftUI
import Foundation

struct FriendsListView: View {
    @StateObject private var viewModel = FriendsListViewModel()
    
    var body: some View {
        
        NavigationStack {
            List(viewModel.friends) { friend in
                
                NavigationLink(destination: FriendsMapView(friend: friend)) {
                    HStack {
                        
                        if let url = URL(string: "https://flagcdn.com/80x60/\(friend.isoCountryCode.lowercased()).png") {
                            
                            AsyncImage(url: url) { image in
                                image.resizable()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 30, height: 20)
                        }
                        
                        VStack(alignment: .leading) {
                            Text(friend.name)
                                .font(.headline)
                            Text(friend.phoneNumber)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Friends List")
            .onAppear {
                viewModel.fetchFriends()
            }
        }
    }
}

#Preview {
    FriendsListView()
}
