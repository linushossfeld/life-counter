//
//  SettingsStore.swift
//  Life Counter
//
//  Created by Linus on 22.07.25.
//
import SwiftUI
final class SettingsStore: ObservableObject {
    
    // MARK: -Gameplay
    @AppStorage("mode") var mode: GameMode = .classic
    @AppStorage("deltaDelay") var deltaDelay: Double = 1.0
    @AppStorage("playerCount") var playerCount: Int = 2
    
    //MARK: -UI
    @AppStorage("flipButtons") var flipButtons: Bool = false
    
    //MARK: -Feedback
    @AppStorage("haptics") var haptics: Bool = true
    @AppStorage("sound") var sounds : Bool = true
    
}
