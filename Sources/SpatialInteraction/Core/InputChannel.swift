import Foundation
import SwiftUI
import Spatial

/// Represents the source of a spatial interaction input.
public enum InputChannel: Equatable {
    /// Eye gaze input with origin, direction, and confidence.
    case gaze(origin: Point3D, direction: Vector3D, confidence: Double)
    
    /// Hand gesture input with specific gesture type and phase.
    case gesture(HandGesture, phase: GesturePhase)
    
    /// Accessibility switch control input.
    case accessibility(SwitchControl)
    
    /// Direct pointer or mouse input.
    case pointer(position: Point3D)
}

/// Represents the types of hand gestures recognized by the system.
public enum HandGesture: Equatable {
    case pinch
    case grab
    case point
    case palm
}

/// The phase of a continuous gesture.
public enum GesturePhase: Equatable {
    case possible
    case began
    case changed
    case ended
    case cancelled
}

/// Represents a specific accessibility switch input.
public enum SwitchControl: Equatable {
    case select
    case next
    case previous
}

/// A unified interaction event containing the input source and timestamp.
public struct InteractionEvent: Equatable {
    public let id: UUID
    public let timestamp: TimeInterval
    public let channel: InputChannel
    
    public init(channel: InputChannel, timestamp: TimeInterval = Date().timeIntervalSince1970) {
        self.id = UUID()
        self.channel = channel
        self.timestamp = timestamp
    }
}
