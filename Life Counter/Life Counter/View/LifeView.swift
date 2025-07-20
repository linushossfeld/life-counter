//
//  LifeView.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import SwiftUI

struct LifeView: View {
    @ObservedObject var gameModel: GameViewModel
    let player: Int
    let color: Color

    @State private var pendingDelta: Int = 0

    // bequemer Zugriff auf das aktuelle Leben
    private var life: Int {
        player == 1 ? gameModel.life1 : gameModel.life2
    }

    var body: some View {
        ZStack {
            // -- dein gewohntes Styling --
            RoundedRectangle(cornerRadius: 30)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [color.opacity(0.7), color]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 10)

            HStack {
                // Minus‑Button
                Button {
                    pendingDelta -= 1
                    gameModel.scheduleChange(
                        player: player,
                        delta: pendingDelta
                    )
                } label: {
                    Image(systemName: "minus")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(color)
                }
                .buttonStyle(CircleButtonStyle())

                Spacer()

                // Anzeige des aktuellen Lebens
                Text("\(life)")
                    .font(.system(size: 60, weight: .black))
                    .foregroundColor(.white)
                    .shadow(radius: 5)

                Spacer()

                // Plus‑Button
                Button {
                    pendingDelta += 1
                    gameModel.scheduleChange(
                        player: player,
                        delta: pendingDelta
                    )
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(color)
                }
                .buttonStyle(CircleButtonStyle())
            }
            .padding(.horizontal, 40)

            // Overlay für das Pending‑Delta
            if pendingDelta != 0 {
                Text(pendingDelta > 0 ? "+\(pendingDelta)" : "\(pendingDelta)")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)
                    .shadow(radius: 3)
                    .offset(y: -80)
            }
        }
        .onChange(of: life) { _ in
            // Sobald das VM‑Leben sich ändert, löschen wir das Pending‑Feedback
            pendingDelta = 0
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal)
    }
}
