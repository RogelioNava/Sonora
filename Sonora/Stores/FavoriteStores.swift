//
//  FavoriteStores.swift
//  Parcial 2
//
//  Created by Emiliano Montes Gómez on 07/10/26.
//

import Foundation
import Combine

@MainActor
final class FavoriteStores: ObservableObject {
    @Published private(set) var favoriteTrackIDs: Set<Int>
    
    // Clave nueva: los IDs guardados eran de productos, no de canciones.
    private let storageKey = "favoriteTrackIDs"
    
    private let userDefaults: UserDefaults
    
    init(userDefaults: UserDefaults = .standard){
        self.userDefaults = userDefaults
        let storedIDs = userDefaults.array(forKey: storageKey) as? [Int] ?? []
        self.favoriteTrackIDs = Set(storedIDs)
    }
    
    func contains(_ track: Track) -> Bool {
        favoriteTrackIDs.contains(track.id)
    }
    
    func toggle(_ track: Track){
        if contains(track){
            favoriteTrackIDs.remove(track.id)
        }
        else{
            favoriteTrackIDs.insert(track.id)
        }
        
        save()
    }
    
    private func save(){
        let sortedIDs = favoriteTrackIDs.sorted()
        userDefaults.set(sortedIDs, forKey: storageKey)
    }
    
}
