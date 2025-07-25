//
//  GameViewModel.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import Foundation

class GameViewModel: ObservableObject {

    @Published var history = HistoryViewModel()
    @Published var life1: Int {
        didSet {
            history.log(player: 1, delta: life1 - oldValue, newLife: life1)
        }
    }
    @Published var life2: Int {
        didSet {
            history.log(player: 2, delta: life2 - oldValue, newLife: life2)
        }
    }
    @Published var resetToken = UUID()

    private var pendingItems: [Int: DispatchWorkItem] = [:]
    private let settings : SettingsStore

    init(settings: SettingsStore) {
        let start = settings.mode.startingLife
        self.life1 = start
        self.life2 = start
        self.settings = settings
    }

    func scheduleChange(player: Int, delta: Int) {
        // vorherige Anfrage abbrechen
        pendingItems[player]?.cancel()

        let item = DispatchWorkItem { [weak self] in
            guard let self = self else { return }
            self.changeLife(player: player, by: delta)
        }
        pendingItems[player] = item
        DispatchQueue.main.asyncAfter(deadline: .now() + settings.deltaDelay, execute: item)
    }

    private func changeLife(player: Int, by delta: Int) {
        if player == 1 { life1 += delta } else { life2 += delta }
    }

    func resetToDefaultLife(for mode: GameMode) {
        pendingItems.values.forEach { $0.cancel() }
        pendingItems.removeAll()

        life1 = mode.startingLife
        life2 = mode.startingLife
        history.clear()

        resetToken = UUID()
    }

    private func logChange(_ player: Int, old: Int, new: Int) {
        history.log(player: player, delta: new - old, newLife: new)
    }
}
