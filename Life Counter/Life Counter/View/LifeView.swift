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

    @State private var pendingDelta: Int = 0
    @State private var workItem: DispatchWorkItem?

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

            HStack {

                if player == 2 {
                    Button {
                        pendingDelta += 1
                        scheduleApplyDelta()
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 30, weight: .bold))
                            .foregroundColor(color)
                    }
                    .buttonStyle(CircleButtonStyle())

                    Spacer()

                    Text("\(life)")
                        .font(.system(size: 60, weight: .black))
                        .foregroundColor(.white)
                        .shadow(radius: 5)

                    Spacer()

                    Button {
                        pendingDelta -= 1
                        scheduleApplyDelta()
                    } label: {
                        Image(systemName: "minus")
                            .font(.system(size: 30, weight: .bold))
                            .foregroundColor(color)
                    }
                    .buttonStyle(CircleButtonStyle())
                } else {

                    Button {
                        pendingDelta -= 1
                        scheduleApplyDelta()
                    } label: {
                        Image(systemName: "minus")
                            .font(.system(size: 30, weight: .bold))
                            .foregroundColor(color)
                    }
                    .buttonStyle(CircleButtonStyle())

                    Spacer()

                    Text("\(life)")
                        .font(.system(size: 60, weight: .black))
                        .foregroundColor(.white)
                        .shadow(radius: 5)

                    Spacer()

                    Button {
                        pendingDelta += 1
                        scheduleApplyDelta()
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 30, weight: .bold))
                            .foregroundColor(color)
                    }
                    .buttonStyle(CircleButtonStyle())
                }
            }
            .padding(.horizontal, 40)

            if pendingDelta != 0 {
                Text(
                    pendingDelta > 0
                        ? "+\(pendingDelta)"
                        : "\(pendingDelta)"
                )
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(.white)
                .shadow(radius: 3)
                .offset(y: -80)
                .transition(.opacity)

            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.horizontal)
    }

    private func scheduleApplyDelta() {

        workItem?.cancel()

        let item = DispatchWorkItem {
            life += pendingDelta
            pendingDelta = 0
            workItem = nil
        }
        workItem = item

        DispatchQueue.main.asyncAfter(deadline: .now() + 1, execute: item)
    }
}


struct LifeView_Previews: PreviewProvider {
    // 1) State-Variable für die Preview
    @State static private var life = 25

    static var previews: some View {
        // 2) Binding aus dem State
        LifeView(
            life: $life,
            color: Color("PastelBlue"),
            player: 2
        )
        .previewLayout(.sizeThatFits)
        .padding()
    }
}
