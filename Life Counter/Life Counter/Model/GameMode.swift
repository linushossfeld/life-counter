//
//  GameMode.swift
//  Life Counter
//
//  Created by Linus on 23.07.25.
//
extension GameMode {
    var defaultTimerSeconds: Int {
        switch self {
        case .classic: return 55 * 60
        case .blitz:   return 35 * 60
        }
    }
}

enum GameMode: String, CaseIterable, Identifiable {
    case classic = "CC"
    case blitz   = "Blitz"
    var id: Self { self }

    var startingLife: Int {
        switch self {
        case .classic: return 40
        case .blitz:   return 20
        }
    }
}
