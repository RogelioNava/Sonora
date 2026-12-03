//
//  FocusTimer.swift
//  Sonora
//

import Foundation

// Temporizador de una plantilla y registro de su sesión.
struct FocusTimer: Hashable, Codable {
    var duration: Int                // en minutos, 0  cuando no hay temporizador.
    var interval: Interval?          // nil -> cuenta atrás simple.
    var hasAlarm = true
    var alarmVolume = 1.0            // Volumen de la alarma (100%).
    var date: Date?                  // Inicio de la última sesión.
    var isCompleted = false

    // Pomodoro.
    struct Interval: Hashable, Codable {
        
        // Enfoque y Descanso (en minutos).
        var focus: Int
        var rest: Int

        static let pomodoro = Interval(focus: 25, rest: 5)
    }

    // Duración total en segundos; nil si no hay temporizador.
    var totalSeconds: Int? {
        duration > 0 ? duration * 60 : nil
    }

    // En qué parte del ciclo va la sesión después de `elapsed` segundos.
    func phase(at elapsed: Int) -> (isRest: Bool, secondsLeft: Int)? {
        
        // nil si la plantilla no usa intervalos.
        guard let interval, interval.focus > 0 else { return nil }
        let focus = interval.focus * 60
        let cycle = focus + max(interval.rest, 0) * 60
        let position = elapsed % cycle
        
        if position < focus {
            return (false, focus - position)
        }
        return (true, cycle - position)
    }
}
