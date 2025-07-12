//
//  TimerViewModel.swift
//  Life Counter
//
//  Created by Linus on 12.07.25.
//
import Foundation
import Combine

class TimerViewModel: ObservableObject {
    @Published var timeRemaining: Int

    private var timerCancellable: AnyCancellable?
    
    private var minutes: Int {
        timeRemaining / 60
    }

    private var seconds: Int {
        timeRemaining % 60
    }

    var timeString: String {
        String(format: "%02d:%02d", minutes, seconds)
    }

    init(start: Int) {
        self.timeRemaining = start
    }

    func startCountdown() {
        
        guard timerCancellable == nil else { return }

        timerCancellable =
            Timer
            .publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self else { return }

                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.stopCountdown()
                }
            }
    }

    func stopCountdown() {
        timerCancellable?.cancel()
        timerCancellable = nil
    }

    func reset(to value: Int) {
        stopCountdown()
        timeRemaining = value
    }

    deinit {
        stopCountdown()
    }

}
