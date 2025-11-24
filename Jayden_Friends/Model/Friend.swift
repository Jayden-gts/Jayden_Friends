//
//  Friend.swift
//  Jayden_Friends
//
//  Created by Jayden Seto on 2025-11-23.
//

import Foundation

struct Friend: Identifiable, Codable {
    var id: String
    var name: String
    var phoneNumber: String
    var city: String
    var country: String
    var email: String
}
