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

    @State private var isPressed = false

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
                    gameModel.resetAll()
                } label: {

                    Image(systemName: "arrow.clockwise.heart.fill")
                        .font(.system(size: 50))
                        .foregroundColor(Color(UIColor.systemGray))
                        .shadow(radius: 4)

                }

                Button {

                    if isPressed {
                        timerModel.stopCountdown()
                        isPressed = false
                    } else {
                        timerModel.startCountdown()
                        isPressed = true
                    }

                } label: {
                    isPressed
                        ? Image(systemName: "pause.circle.fill")
                        : Image(systemName: "play.circle.fill")

                }
                .buttonStyle(ControlButtonStyle())

                Text("\(timerModel.timeString)")
                    .font(.system(size: 30, weight: .bold, design: .monospaced))

                Button {

                    timerModel.reset(
                        to:
                            gameModel.mode == "CC" ? 55 * 60 : 35 * 60
                    )

                    isPressed = false

                } label: {
                    Image(
                        systemName:
                            "arrow.trianglehead.2.clockwise.rotate.90.circle.fill"
                    )
                }
                .buttonStyle(ControlButtonStyle())

                Button {
                    gameModel.changeMode()
                    timerModel.reset(
                        to:
                            gameModel.mode == "CC" ? 55 * 60 : 35 * 60
                    )

                    isPressed = false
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
        .padding(.vertical)
        .background(
            Color(UIColor.systemBackground)
                .ignoresSafeArea()
        )
    }
}

struct ControlButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 50))
            .foregroundColor(Color(UIColor.systemGray))
            .shadow(radius: 4)
    }
}

#Preview {
    ContentView()
}
