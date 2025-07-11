//
//  ContentView.swift
//  Life Counter
//
//  Created by Linus on 08.07.25.
//
import SwiftUI

struct ContentView: View {
    @StateObject private var gameModel = GameModelView()

    var body: some View {
        VStack(spacing: 24) {

            LifeView(
                life: $gameModel.life1,
                color: Color("PastelRed"),
                player: 1
            )
            .rotationEffect(.degrees(180))

            HStack(spacing: 48) {
                Button {
                    gameModel.resetAll()
                } label: {
                    Image("Meeple")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                        .background(
                            Circle()
                                .fill(Color(UIColor.darkGray))
                                .frame(width: 50, height: 50)
                        )
                        .clipShape(Circle())
                        .overlay(
                            Circle()
                                .stroke(Color.white, lineWidth: 3)
                                .frame(width: 50, height: 50)
                        )
                        .shadow(radius: 4)
                }
                .font(.headline)
                .foregroundColor(Color(UIColor.systemGray))
                .padding(.vertical, 8)
                .padding(.horizontal, 20)
                .cornerRadius(12)
                
                
                Button {
                    gameModel.changeMode()
                } label: {
                    Image(systemName: "gamecontroller.circle.fill")
                        .font(.system(size: 50))
                        .foregroundColor(Color(UIColor.systemGray))
                        .shadow(radius: 4)
                        .overlay(
                            Circle()
                                .stroke(Color.white, lineWidth: 3)
                                .frame(width: 50, height: 50)
                        )
                    
                }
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

#Preview {
    ContentView()
}
