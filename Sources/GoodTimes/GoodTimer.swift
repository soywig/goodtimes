//
//  GoodTimer.swift
//  GoodTimes
//
//  Created by Lucas Rubio on 20/7/25.
//

import Foundation

@available(macOS 10.15, *)
@available(iOS 13.0, *)
public class GoodTimer {
    public private(set) var isOn: Bool = false
    private var referenceDate: Date? = nil
    private var pauseValue: TimeInterval? = nil
    
    public var currentTime: TimeInterval {
        guard let referenceDate else { return 0 }
        if let pauseValue {
            return pauseValue
        }
        return referenceDate.distance(to: Date())
    }
    
    @discardableResult
    public func start() -> GoodTimer {
        isOn = true
        if let pauseValue {
            referenceDate = Date().addingTimeInterval(-pauseValue)
        } else {
            referenceDate = Date()
        }
        pauseValue = nil
        return self
    }
    
    public func pause() {
        isOn = false
        pauseValue = currentTime
    }
    
    public func stop() {
        isOn = false
        referenceDate = nil
        pauseValue = nil
    }
    
    public init() {}
}
