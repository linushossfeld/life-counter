//
//  LifeCounterApp.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//

import SwiftUI

@main
struct LifeCounterApp: App {

    @StateObject private var settings : SettingsStore
    @StateObject private var gameModel : GameViewModel
    @StateObject private var timerModel: TimerViewModel

    init() {
        let s = SettingsStore()
        _settings = StateObject(wrappedValue: s)
        _gameModel = StateObject(wrappedValue: GameViewModel(settings: s))
        _timerModel = StateObject(
            wrappedValue: TimerViewModel(start: s.mode.defaultTimerSeconds)
        )
    }

    var body: some Scene {
        WindowGroup {
            ContentView(gameModel: gameModel, timerModel: timerModel)
                .environmentObject(settings)
        }
    }
}
