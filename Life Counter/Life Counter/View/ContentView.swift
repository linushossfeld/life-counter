//
//  ContentView.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import SwiftUI

struct ContentView: View {

    @StateObject private var gameModel = GameViewModel()
    @StateObject private var timerModel = TimerViewModel(start: 55 * 60)

    @State private var isTimerRunning = false

    var body: some View {
        VStack(spacing: 24) {

            LifeView(
                life: $gameModel.life1,
                color: Color("PastelRed"),
                player: 1
            )
            .rotationEffect(.degrees(180))

            HStack {

                Button {
                    gameModel.resetToDefaultLife()
                } label: {

                    Image(systemName: "arrow.clockwise.heart.fill")
                        .font(.system(size: 50))
                        .foregroundColor(Color(UIColor.systemGray))
                        .shadow(radius: 4)
                }
                
                TimerControlsView(isRunning: $isTimerRunning,
                                  timerModel: timerModel,
                                  gameMode: gameModel.mode)

                Button {
                    gameModel.toggleMode()
                    timerModel.reset(to: gameModel.mode.startingLife)

                    isTimerRunning = false
                } label: {
                    Image(systemName: "gamecontroller.circle.fill")
                }
                .buttonStyle(ControlButtonStyle())

            }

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

}

#Preview {
    ContentView()
}
