//
//  ObservableGoodTimer.swift
//  GoodTimes
//
//  Created by Lucas Rubio on 20/7/25.
//

import Foundation

@available(macOS 10.15, *)
@available(iOS 13.0, *)
public class ObservableGoodTimer: ObservableObject {
    private var goodTimer = GoodTimer()
    private var evilTimer: Timer? = nil
    
    private var updateInterval: TimeInterval = 1/100
    
    @Published public private(set) var isOn = false
    
    @Published public var currentTime: TimeInterval = 0
    
    private var tickFrequency: TimeInterval? = nil
    private var onTick: () -> () = {}
    private var lastTick: TimeInterval = 0
    private var nextTick: TimeInterval? {
        guard let tickFrequency else { return nil }
        return lastTick + tickFrequency
    }
    
    public func start() {
        isOn = true
        evilTimer?.invalidate()
        evilTimer = Timer.scheduledTimer(withTimeInterval: updateInterval, repeats: true) { [weak self] _ in
            guard let self else { return }
            DispatchQueue.main.async {
                self.currentTime = self.goodTimer.currentTime
                // Run user code
                if let nextTick = self.nextTick {
                    if self.currentTime > nextTick {
                        self.lastTick = nextTick
                        print("running user code")
                        self.onTick()
                    }
                }
            }
        }
        goodTimer.start()
    }
    
    public func pause() {
        isOn = false
        goodTimer.pause()
        evilTimer?.invalidate()
    }
    
    public func stop() {
        isOn = false
        goodTimer.stop()
        currentTime = 0
        evilTimer?.invalidate()
    }
    
    public init(
        updateInterval: TimeInterval = 1/100
    ) {
        self.updateInterval = updateInterval
    }
    
    public init(
        updateInterval: TimeInterval = 1/100,
        ticksEvery tickFrequency: TimeInterval?,
        onTick: @escaping () -> ()
    ) {
        self.updateInterval = updateInterval
        self.tickFrequency = tickFrequency
        self.onTick = onTick
    }
}
