//
//  AddFriendViewModel.swift
//  Jayden_Friends
//
//  Created by Jayden Seto on 2025-11-23.
//
import Foundation
import Firebase
import FirebaseFirestore
import CoreLocation

class AddFriendViewModel: ObservableObject {
    @Published var friendId: String = ""
    @Published var friendName: String = ""
    @Published var friendEmail: String = ""
    @Published var friendCity: String = ""
    @Published var friendCountry: String = ""
    @Published var friendPhoneNumber: String = ""
    

    func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return NSPredicate(format:"SELF MATCHES %@", emailRegEx).evaluate(with: email)
    }
    
    var canSave: Bool {
            !friendName.isEmpty &&
            !friendEmail.isEmpty &&
            !friendCity.isEmpty &&
            !friendCountry.isEmpty &&
            friendPhoneNumber.count >= 10 &&
            friendPhoneNumber.count <= 12 &&
            friendPhoneNumber.allSatisfy({ $0.isNumber })
        }
    
    func validateName() -> String? {
        friendName.isEmpty ? "Name cannot be empty" : nil
    }
    func validateEmail() -> String? {
        if friendEmail.isEmpty {
            return "Email cannot be empty"
        }
        if !isValidEmail(friendEmail) {
            return "Please enter a valid email"
        }
        return nil
    }
    func validateCity() -> String? {
        friendCity.isEmpty ? "City cannot be empty" : nil
    }
    func validateCountry() -> String? {
        friendCountry.isEmpty ? "Country cannot be empty" : nil
    }
    func validatePhoneNumber() -> String? {
        friendPhoneNumber.count < 10 || friendPhoneNumber.count > 12 || !friendPhoneNumber.allSatisfy({ ("0"..."9").contains($0) }) || friendPhoneNumber.isEmpty ? "Please enter a valid phone number." : nil
    }

    func clearFields() {
            friendName = ""
            friendEmail = ""
            friendCity = ""
            friendCountry = ""
            friendPhoneNumber = ""
        }
    
    
    func geoCodeAddress(_ address: String) async throws -> GeoCodedLocation {
        let geocoder = CLGeocoder()
        
        let placemarks = try await geocoder.geocodeAddressString(address)
        
        guard let placemark = placemarks.first,
            let location = placemark.location else {
            throw NSError(domain: "GeoCodingError", code: 1, userInfo: nil)
        }
        let isoCountryCode = placemark.isoCountryCode ?? "Unknown"
        
        return GeoCodedLocation(
            latitude: location.coordinate.latitude, longitude: location.coordinate.longitude, isoCountryCode: isoCountryCode
        )
    }
    
    
    func addFriend() async throws{
        let address = "\(friendCity), \(friendCountry)"
        let location = try await geoCodeAddress(address)
        
        let friendData: [String: Any] = [
            "name": friendName,
            "email": friendEmail,
            "city": friendCity,
            "country": friendCountry,
            "phoneNumber": friendPhoneNumber,
            "latitude": location.latitude,
            "longitude": location.longitude,
            "isoCountryCode": location.isoCountryCode.lowercased()
            
        ]
        let db = Firestore.firestore()
        return try await withCheckedThrowingContinuation { continuation in
            db.collection("friends").addDocument(data: friendData) { error in
                if let error = error {
                    print("Error saving friend to db: \(error.localizedDescription)")
                    // Throw the error so the outer Task can catch it
                    continuation.resume(throwing: error)
                } else {
                    print("Friend successfully added")
                    // Success: Return Void
                    continuation.resume(returning: ())
                }
            }
        }
    }
}
