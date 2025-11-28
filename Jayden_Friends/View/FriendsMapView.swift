//
//  FriendsMapView.swift
//  Jayden_Friends
//
//  Created by Jayden Seto on 2025-11-23.
//


import SwiftUI
import Foundation
import MapKit

struct FriendsMapView: View {
    let friend: Friend
    @State private var region = MKCoordinateRegion()
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(
            latitude: 43.467, longitude: -79.687
            ),
            span: .init(latitudeDelta: 0.1, longitudeDelta: 0.1)
        )
    )
    
    var body: some View {
            
            Map(position: $cameraPosition) {
              
                Marker(friend.name, coordinate: CLLocationCoordinate2D(latitude: friend.latitude, longitude: friend.longitude))
                    .tint(.red)
            }
            .onAppear {
                
                cameraPosition = .region(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(latitude: friend.latitude, longitude: friend.longitude),
                        span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
                    )
                )
            }
            .mapControls {
                
                MapUserLocationButton()
                MapCompass()
            }
        }
    }
