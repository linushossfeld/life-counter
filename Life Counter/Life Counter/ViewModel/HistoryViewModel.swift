//
//  HistoryViewModel.swift
//  Life Counter
//
//  Created by Linus on 19.07.25.
//
import Foundation
import Combine

struct HistoryEntry: Identifiable {
    let id = UUID()
    let timestamp: Date
    let player: Int
    let delta: Int
    let newLife: Int
}

class HistoryViewModel: ObservableObject {
    
    @Published var entries : [HistoryEntry] = []
    
    // Log a gamestate for game history
    func log (player: Int, delta: Int, newLife: Int) {
        
        let entry = HistoryEntry(
            timestamp: Date(),
            player: player,
            delta: delta,
            newLife: newLife)
        
        entries.append(entry)
    }
    
    // Clear the history-cache
    func clear() {
        entries.removeAll()
    }
    
}
