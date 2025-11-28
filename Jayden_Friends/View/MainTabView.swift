//
//  MainTabView.swift
//  Jayden_Friends
//
//  Created by Jayden Seto on 2025-11-27.
//
import SwiftUI


struct MainTabView: View {
    var body: some View {
        TabView {
            NavigationView {
                ContentView()
            }
            .tabItem {
                Image(systemName: "person.badge.plus")
                Text("Add Friend")
            }

            NavigationView {
                FriendsListView()
            }
            .tabItem {
                Image(systemName: "list.bullet")
                Text("Friends List")
            }
        }
    }
}
