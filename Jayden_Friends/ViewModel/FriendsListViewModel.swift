//
//  FriendsListViewModel.swift
//  Jayden_Friends
//
//  Created by Jayden Seto on 2025-11-27.
//

import Foundation
import Firebase
import FirebaseFirestore
import CoreLocation

class FriendsListViewModel: ObservableObject {
    @Published var friends: [Friend] = []
    
    func fetchFriends() {
        let db = Firestore.firestore()
        db.collection("friends").addSnapshotListener { snapshot, error in
            if let error = error {
                print("Error fetching friends: \(error.localizedDescription)")
                return
            }
            guard let documents = snapshot?.documents else { return }
            
            self.friends = documents.compactMap { document in
                var data = document.data()
                
                data["id"] = document.documentID
                
                do {
                    let jsonData = try JSONSerialization.data(withJSONObject: data)
                    return try JSONDecoder().decode(Friend.self, from: jsonData)
                } catch {
                    print("Decode Error: \(error)")
                    return nil
                }
            }
        }
    }
}
    

