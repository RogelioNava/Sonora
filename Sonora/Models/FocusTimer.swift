//
//  FocusTimer.swift
//  Sonora
//

import Foundation

/// Temporizador de una plantilla y registro de su sesión.
struct FocusTimer: Hashable, Codable {
    var duration: Int                // minutos; 0 = sin temporizador
    var interval: Interval?          // nil = cuenta atrás simple
    var hasAlarm = true
    var alarmVolume = 1.0            // 0…1
    var date: Date?                  // inicio de la última sesión
    var isCompleted = false

    /// Ciclo Pomodoro: enfoque y descanso, en minutos.
    struct Interval: Hashable, Codable {
        var focus: Int
        var rest: Int

        static let pomodoro = Interval(focus: 25, rest: 5)
    }

    /// Duración total en segundos; nil si no hay temporizador.
    var totalSeconds: Int? {
        duration > 0 ? duration * 60 : nil
    }

    /// En qué parte del ciclo va la sesión después de `elapsed` segundos.
    /// nil si la plantilla no usa intervalos.
    func phase(at elapsed: Int) -> (isRest: Bool, secondsLeft: Int)? {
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
