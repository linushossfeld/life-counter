//
//  LifeView.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import SwiftUI
import AudioToolbox

struct LifeView: View {
    @ObservedObject var gameModel: GameViewModel
    @EnvironmentObject var settings: SettingsStore
    let player: Int
    let color: Color

    @State private var pendingDelta: Int = 0

    private var life: Int { player == 1 ? gameModel.life1 : gameModel.life2 }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 30)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [color.opacity(0.7), color]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 10)

            if player == 1 {
                HStack {
                    leftButton
                    Spacer()
                    lifeLabel
                    Spacer()
                    rightButton
                }
                .padding(.horizontal, 40)
            } else {
                HStack {
                    rightButton
                    Spacer()
                    lifeLabel
                    Spacer()
                    leftButton
                }
                .padding(.horizontal, 40)
            }

            if pendingDelta != 0 {
                deltaOverlay
            }
        }
        .onChange(of: life) { _ in pendingDelta = 0 }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal)
    }

    // MARK: - Computed subviews

    @ViewBuilder
    private var leftButton: some View {
        if settings.flipButtons { plusButton } else { minusButton}
    }

    @ViewBuilder
    private var rightButton: some View {
        if settings.flipButtons { minusButton } else { plusButton}
    }

    private var plusButton: some View {
        lifeButton(delta: +1, systemName: "plus")
    }

    private var minusButton: some View {
        lifeButton(delta: -1, systemName: "minus")
    }

    private var lifeLabel: some View {
        Text("\(life)")
            .font(.system(size: 60, weight: .black))
            .foregroundColor(.white)
            .shadow(radius: 5)
    }

    private var deltaOverlay: some View {
        Text(pendingDelta > 0 ? "+\(pendingDelta)" : "\(pendingDelta)")
            .font(.system(size: 30, weight: .bold))
            .foregroundColor(.white)
            .shadow(radius: 3)
            .offset(y: -80)
    }

    // MARK: - Helpers
    private func lifeButton(delta: Int, systemName: String) -> some View {
        Button {
            apply(delta)
            
            if settings.haptics {
                let generator = UIImpactFeedbackGenerator(style: .heavy)
                generator.impactOccurred()
            }
            
            if settings.sounds {
                AudioServicesPlaySystemSound(1104)
            }
            
        } label: {
            Image(systemName: systemName)
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(color)
        }
        .buttonStyle(CircleButtonStyle())
    }

    private func apply(_ change: Int) {
        pendingDelta += change
        gameModel.scheduleChange(player: player, delta: pendingDelta)
    }
}
