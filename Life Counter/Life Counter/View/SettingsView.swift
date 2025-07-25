//
//  SettingsView.swift
//  Life Counter
//
//  Created by Linus on 22.07.25.
//
import Foundation
import SwiftUI

struct SettingsView: View {

    @EnvironmentObject var settings: SettingsStore
    @ObservedObject var gameModel: GameViewModel
    let onClearHistory: () -> Void

    var body: some View {

        Form {
            gameplay
            ui
            feedback
            credits
        }
        .navigationTitle("Settings")
    }

    private var gameplay: some View {
        Section {

            VStack(alignment: .leading, spacing: 8) {
                Text("Mode").font(.headline)
                Picker("Mode", selection: $settings.mode) {
                    ForEach(GameMode.allCases) { mode in
                        Text(mode.rawValue).tag(mode)
                    }
                }
                .pickerStyle(.segmented)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Input-Delay").font(.headline)
                Slider(value: $settings.deltaDelay, in: 0.5...3, step: 0.1)
                Text(
                    settings.deltaDelay.formatted(
                        .number.precision(.fractionLength(0...1))
                    ) + " s"
                )
                .font(.caption.monospacedDigit())
                .foregroundStyle(.secondary)
            }

            Picker("Number of Players", selection: $settings.playerCount) {
                ForEach(1...6, id: \.self) { i in
                    Text("\(i)").tag(i)
                }
            }
            .pickerStyle(.wheel)
            .frame(maxHeight: 120)

        } header: {
            Text("Gameplay")
        }

    }

    private var ui: some View {
        Section {
            Toggle("Flip Buttons", isOn: $settings.flipButtons)

        } header: {
            Text("UI")
        }
    }

    //TODO: NOT WORKING
    private var feedback: some View {
        Section {
            VStack(alignment: .leading, spacing: 16) {
                Toggle("Haptics", isOn: $settings.haptics)
                Toggle("Sound", isOn: $settings.sounds)
            }
        } header: {
            Text("Feedback")
        }
    }

    private var credits: some View {
        Section {
            Text("Linus Hoßfeld")

        } header: {
            Text("Credits")
        }
    }
}
