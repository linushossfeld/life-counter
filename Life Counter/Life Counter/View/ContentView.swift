//
//  ContentView.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import SwiftUI

struct ContentView: View {

    @ObservedObject var gameModel: GameViewModel
    @ObservedObject var timerModel : TimerViewModel
    @EnvironmentObject var settings: SettingsStore

    @State private var isTimerRunning = false
    @State private var showHistory = false
    @State private var showSettings = false

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {

                LifeView(
                    gameModel: gameModel,
                    player: 1,
                    color: Color("PastelRed")
                )
                .rotationEffect(.degrees(180))
                .id(gameModel.resetToken)

                Text("\(timerModel.timeString)")
                    .font(.system(size: 36, weight: .bold, design: .monospaced))
                    .rotationEffect(.degrees(180))

                HStack {

                    Button {
                        showHistory = true
                    } label: {
                        Image(systemName: "clock.arrow.circlepath")
                    }
                    .buttonStyle(ControlButtonStyle())

                    Button {
                        gameModel.resetToDefaultLife(for: settings.mode)
                    } label: {

                        Image(systemName: "arrow.clockwise.heart.fill")

                    }.buttonStyle(ControlButtonStyle())

                    TimerControlsView(
                        isRunning: $isTimerRunning,
                        timerModel: timerModel,
                        gameMode: settings.mode
                    )
                    
                    Button {
                        showSettings = true
                    } label: {
                        Image(systemName: "gearshape.circle.fill")
                    }
                    .buttonStyle(ControlButtonStyle())

                }

                Text("\(timerModel.timeString)")
                    .font(.system(size: 36, weight: .bold, design: .monospaced))

                LifeView(
                    gameModel: gameModel,
                    player: 2,
                    color: Color("PastelBlue")
                )
                .id(gameModel.resetToken)
            }
            .sheet(isPresented: $showSettings) {
                NavigationStack {
                    SettingsView(
                        gameModel: gameModel,
                        onClearHistory: {
                            gameModel.history.clear()
                        }
                    )
                }
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $showHistory) {
                HistoryView(viewModel: gameModel.history)
                    .presentationDragIndicator(.visible)
                    .presentationDetents([.medium, .large])
            }
            .onAppear {
                UIApplication.shared.isIdleTimerDisabled = true
            }
            .onDisappear {
                UIApplication.shared.isIdleTimerDisabled = false
            }
            .onChange(of: settings.mode) { newMode in
                applyModeChange(newMode)
            }
            .padding(.vertical)
            .background(
                Color(UIColor.systemBackground)
                    .ignoresSafeArea()
            )
        }
        
    }

    private func applyModeChange(_ mode: GameMode) {
        
        gameModel.resetToDefaultLife(for: mode)
        timerModel.reset(to: mode.defaultTimerSeconds)
        isTimerRunning = false
    }
}


