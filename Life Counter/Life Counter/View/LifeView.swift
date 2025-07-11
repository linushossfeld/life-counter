//
//  LifeView.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import SwiftUI

struct LifeView: View {
    @Binding var life: Int
    let color: Color
    let player: Int

    var body: some View {
        ZStack {

            RoundedRectangle(cornerRadius: 30)
                .fill(LinearGradient(
                    gradient: Gradient(colors: [color.opacity(0.7), color]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 10)

            HStack(spacing: 40) {

                Button {
                    life += 1
                } label: {
                    Image(systemName: "plus")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(color)
                }
                .buttonStyle(CircleButtonStyle())

                Text("\(life)")
                    .font(.system(size: 60, weight: .black))
                    .foregroundColor(.white)
                    .shadow(radius: 5)

                Button {
                    life -= 1
                } label: {
                    Image(systemName: "minus")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(color)
                }
                .buttonStyle(CircleButtonStyle())
            }
            .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal)
    }
}

struct CircleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .frame(width: 60, height: 60)
            .background(Color.white.opacity(0.9))
            .clipShape(Circle())
            .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 5)
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
    }
}

struct LifeView_Previews: PreviewProvider {
    // 1) State-Variable für die Preview
    @State static private var life = 25

    static var previews: some View {
        // 2) Binding aus dem State
        LifeView(life: $life,
                 color: Color("PastelBlue"),
                 player: 2)
            .previewLayout(.sizeThatFits)
            .padding()
    }
}

