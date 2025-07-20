//
//  TimerControlView.swift
//  Life Counter
//
//  Created by Linus on 18.07.25.
//
import SwiftUI

struct TimerControlsView: View {
    @Binding var isRunning: Bool
    @ObservedObject var timerModel: TimerViewModel
    let gameMode: GameMode

    var body: some View {
        HStack {
            Button {
                if isRunning {
                    timerModel.stopCountdown()
                    isRunning = false
                } else {
                    timerModel.startCountdown()
                    isRunning = true
                }

            } label: {
                isRunning
                    ? Image(systemName: "pause.circle.fill")
                    : Image(systemName: "play.circle.fill")

            }
            .buttonStyle(ControlButtonStyle())


            Button {

                timerModel.reset(to: gameMode == .classic ? 55*60 : 35*60)
                isRunning = false

            } label: {
                Image(
                    systemName:
                        "arrow.trianglehead.2.clockwise.rotate.90.circle.fill"
                )
            }
            .buttonStyle(ControlButtonStyle())
        }
    }
}
