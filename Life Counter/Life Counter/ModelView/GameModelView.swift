import Combine
//
//  GameModelView.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import Foundation

class GameModelView: ObservableObject {
    @Published var life1: Int = 40
    @Published var life2: Int = 40
    @Published var mode: String = "CC"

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

    func resetAll() {
        
        if mode == "CC" {
            life1 = 40
            life2 = 40
        } else {
            life1 = 20
            life2 = 20
        }
    }

    func changeMode() {

        if mode == "Blitz" {
            life1 = 40
            life2 = 40
            mode = "CC"
        } else {
            life1 = 20
            life2 = 20
            mode = "Blitz"
        }

    }
}
