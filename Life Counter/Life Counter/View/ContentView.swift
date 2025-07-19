//
//  ContentView.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import SwiftUI

struct ContentView: View {

    @StateObject private var gameModel = GameViewModel()
    @ObservedObject var timerModel = TimerViewModel(start: 55 * 60)

    @State private var isTimerRunning = false

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {

                LifeView(
                    life: $gameModel.life1,
                    color: Color("PastelRed"),
                    player: 1
                )
                .rotationEffect(.degrees(180))
                
                Text("\(timerModel.timeString)")
                    .font(.system(size: 36, weight: .bold, design: .monospaced))
                    .rotationEffect(.degrees(180))

                HStack {
                    
                    NavigationLink(destination: HistoryView(viewModel: gameModel.history)) {
                        Image(systemName: "clock.arrow.circlepath")
                    }
                    .buttonStyle(ControlButtonStyle())

                    Button {
                        gameModel.resetToDefaultLife()
                    } label: {

                        Image(systemName: "arrow.clockwise.heart.fill")
                            
                    }.buttonStyle(ControlButtonStyle())
                    
                    TimerControlsView(
                        isRunning: $isTimerRunning,
                        timerModel: timerModel,
                        gameMode: gameModel.mode
                    )

                    Button {
                        gameModel.toggleMode()
                        timerModel.reset(to: gameModel.mode.startingLife)

                        isTimerRunning = false
                    } label: {
                        Image(systemName: "gamecontroller.circle.fill")
                    }
                    .buttonStyle(ControlButtonStyle())

                }
                
                Text("\(timerModel.timeString)")
                    .font(.system(size: 36, weight: .bold, design: .monospaced))

                LifeView(
                    life: $gameModel.life2,
                    color: Color("PastelBlue"),
                    player: 2
                )
            }
            .onAppear {
                UIApplication.shared.isIdleTimerDisabled = true
            }
            .onDisappear {
                UIApplication.shared.isIdleTimerDisabled = false
            }
            .padding(.vertical)
            .background(
                Color(UIColor.systemBackground)
                    .ignoresSafeArea()
            )
        }
        .navigationTitle("Life Counter")
    }

}

#Preview {
    ContentView()
}
