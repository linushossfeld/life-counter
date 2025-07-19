//
//  HistoryView.swift
//  Life Counter
//
//  Created by Linus on 19.07.25.
//
import Foundation
import SwiftUI

struct HistoryView: View {

    @ObservedObject var viewModel: HistoryViewModel

    var body: some View {
        List(viewModel.entries) { entry in
            HStack {
                VStack(alignment: .leading) {
                    Text("Player \(entry.player)")
                        .font(.headline)
                    Text(entry.timestamp, style: .time)
                        .font(.caption)
                }
                Spacer()
                VStack(alignment: .trailing) {
                    Text(entry.delta > 0 ? "+\(entry.delta)" : "\(entry.delta)")
                        .foregroundColor(entry.delta > 0 ? .green : .red)
                    Text("→ \(entry.newLife)")
                        .font(.subheadline)
                }
            }
            .padding(.vertical, 4)
        }
        .navigationTitle("History")
    }
}
