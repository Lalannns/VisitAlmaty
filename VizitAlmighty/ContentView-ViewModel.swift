//
//  ContentView-ViewModel.swift
//  VizitAlmighty
//
//  Created by Allan Auezkhan on 08.06.2026.
//

internal import Combine
import Foundation
import LocalAuthentication
import MapKit
import SwiftUI

extension ContentView {
    @MainActor class ViewModel: ObservableObject {
        @Published var mapRegion = MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 43.2389, longitude: 76.8897),
            span: MKCoordinateSpan(latitudeDelta: 0.15, longitudeDelta: 0.15)
        )
        
        @Published private(set) var locations: [Location]
        @Published var selectedPlace: Location?
        @Published var isUnlocked = false
        
        
        let savePath = FileManager.documentsDirectory.appendingPathComponent("SavedPlaces")
        
        init() {
            do{
                let data = try Data(contentsOf: savePath)
                locations = try JSONDecoder().decode([Location].self, from: data)
            } catch {
                locations = []
            }
        }
        
        func save() {
            do{
                let data = try JSONEncoder().encode(locations)
                try data.write(to: savePath,options: [.atomicWrite, .completeFileProtection])
            } catch {
                print("unable to print data")
            }
        }
        
        func addLocation() {
            let newLocation = Location(id: UUID(), name: "New Location", description: "", latitude: mapRegion.center.latitude, longtitude: mapRegion.center.longitude)
            locations.append(newLocation)
            save()
        }
        
        func updateLocation(location:Location){
            guard let selectedPlace = selectedPlace else { return }
            
            if let index = locations.firstIndex(of: selectedPlace) {
                locations[index] = location
                save()
            }
        }
        func authenticate() {
            let context = LAContext()
            var error: NSError?
            
            if context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error){
                let reason = "Please provide Face ID authentication"
                
                context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) {success, authenticationError in
                    if success{
                        Task{
                            await MainActor.run { @MainActor in 
                                self.isUnlocked = true
                            }
                        }
                    } else {
                        
                    }
                    
                }
            } else {
                
            }
        }
    }
}
