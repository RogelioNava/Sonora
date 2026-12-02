//
//  FocusTimer.swift
//  Sonora
//

import Foundation

/// Temporizador de una plantilla y registro de su sesión.
struct FocusTimer: Hashable, Codable {
    var duration: Int                // minutos
    var interval: Interval?          // nil = cuenta atrás simple
    var hasAlarm = true
    var alarmVolume = 1.0            // 0…1
    var date: Date?                  // inicio de la sesión
    var isCompleted = false

    /// Ciclo Pomodoro: enfoque y descanso, en minutos.
    struct Interval: Hashable, Codable {
        var focus: Int
        var rest: Int
    }
}
