//
//  Time.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation

struct Time {
    let hours: Int
    let minutes: Int
    
    init(hours: Int, minutes: Int) {
        self.hours = hours.clamped(to: .hours)
        self.minutes = minutes.clamped(to: .minutes)
    }

    static func random() -> Time {
        Time(hours: .random(in: Clamp.hours.range), minutes: .random(in: Clamp.minutes.range))
    }
    
    /// The time as Portugal writes it (24-hour "HH:mm").
    /// Formatted directly rather than via a Date, which could fail or shift on daylight-saving days.
    var value: String {
        String(format: "%02d:%02d", hours, minutes)
    }
    
    // TODO: When speaking casually we can drop the hours and minutes.
    
    var hoursWord: String {
        hours == 1 ? "hora" : "horas"
    }
    
    var minutesWord: String {
        minutes == 1 ? "minuto" : "minutos"
    }
    
    /// [How To Tell The Time In Portuguese](https://www.babbel.com/en/magazine/time-in-portuguese)
    
    var valueInWords: String {
        let hoursCardinal: CardinalNumber = Numbers.cardinal(hours)
        let minutesCardinal: CardinalNumber = Numbers.cardinal(minutes)
        let hoursString: String = hoursCardinal.wordString(gender: .feminine, number: .singular)
        let minutesString: String = minutesCardinal.wordString(gender: .masculine, number: .singular)
        switch (hours, minutes) {
        case (0, 0):
            return "meia-noite"
        case (0, 30):
            return "meia-noite e meia"
        case (0, _):
            return "meia-noite e \(minutesString) \(minutesWord)"
        case (12, 0):
            return "meio-dia"
        case (12, 30):
            return "meio-dia e meia"
        case (12, _):
            return "meio-dia e \(minutesString) \(minutesWord)"
        case (_, 0):
            return "\(hoursString) \(hoursWord)"
        case (_, 30):
            return "\(hoursString) \(hoursWord) e meia"
        default:
            return "\(hoursString) \(hoursWord) e \(minutesString) \(minutesWord)"
        }
    }
}
