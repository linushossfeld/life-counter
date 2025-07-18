import Combine
//
//  GameViewModel.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import Foundation

enum GameMode: String {
    case classic = "CC"
    case blitz   = "Blitz"

    var startingLife: Int {
        switch self {
        case .classic: return 40
        case .blitz:   return 20
        }
    }
}

class GameViewModel: ObservableObject {
    @Published var life1: Int = 40
    @Published var life2: Int = 40
    @Published var mode: GameMode = .classic

    func incLife(player: Int) {
        if player == 1 {
            life1 += 1
        } else {
            life2 += 1
        }
    }

    func decLife(player: Int) {
        if player == 1 {
            life1 -= 1
        } else {
            life2 -= 1
        }
    }

    func resetToDefaultLife() {
        life1 = mode.startingLife
        life2 = mode.startingLife
    }

    func toggleMode() {
        mode = (mode == .classic) ? .blitz : .classic
        resetToDefaultLife()
    }
}
