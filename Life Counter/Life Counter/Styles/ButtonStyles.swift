//
//  ButtonStyles.swift
//  Life Counter
//
//  Created by Linus on 18.07.25.
//
import SwiftUI

struct ControlButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 50))
            .foregroundColor(.gray)
            .shadow(radius: 4)
    }
}

struct CircleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(width: 60, height: 60)
            .background(Color.white.opacity(0.9))
            .clipShape(Circle())
            .shadow(radius: 5)
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
    }
}
