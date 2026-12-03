//
//  StorageKeys.swift
//  Sonora
//

import Foundation

// Claves de UserDefaults.
enum StorageKeys {
    static let hasSeenOnboarding = "hasSeenOnboarding"
    static let templates = "templates"            // [Template] en JSON (TemplateStore)

    // Ajustes
    static let masterVolume = "masterVolume" // Double 0…1
    static let nightMode = "nightMode" // Bool
    static let alarmOnFinish = "alarmOnFinish"    // Bool
    static let resumeLastSession = "resumeLastSession" // Bool
    static let lastTemplateID = "lastTemplateID"  // String (UUID)
}
