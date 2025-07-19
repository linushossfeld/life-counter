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
    
    @Published var history = HistoryViewModel()
    @Published var life1: Int = 40 {
        didSet {
            history.log(player: 1, delta: life1 - oldValue, newLife: life1)
        }
    }
    @Published var life2: Int = 40 {
        didSet {
            history.log(player: 2, delta: life2 - oldValue, newLife: life2)
        }
    }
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
        history.clear()
    }

    func toggleMode() {
        mode = (mode == .classic) ? .blitz : .classic
        resetToDefaultLife()
    }
}
