import Foundation
import Spatial
import Observation

/// A central engine that fuses multiple input streams into a unified interaction state.
@Observable
public final class InputFusionEngine {
    /// The underlying state machine driving the interaction logic.
    public let stateMachine: SpatialStateMachine
    
    public init(stateMachine: SpatialStateMachine = SpatialStateMachine()) {
        self.stateMachine = stateMachine
    }
    
    // MARK: - Input Ingestion
    
    /// Process a gaze input update.
    public func updateGaze(origin: Point3D, direction: Vector3D, confidence: Double = 1.0) {
        let event = InteractionEvent(
            channel: .gaze(origin: origin, direction: direction, confidence: confidence)
        )
        stateMachine.update(with: event)
    }
    
    /// Process a hand gesture input.
    public func updateGesture(_ gesture: HandGesture, phase: GesturePhase) {
        let event = InteractionEvent(
            channel: .gesture(gesture, phase: phase)
        )
        stateMachine.update(with: event)
    }
    
    /// Process an accessibility switch input.
    public func triggerSwitch(_ control: SwitchControl) {
        let event = InteractionEvent(
            channel: .accessibility(control)
        )
        stateMachine.update(with: event)
    }
    
    /// Process a pointer event (e.g., trackpad on macOS/iPadOS).
    public func updatePointer(position: Point3D) {
        let event = InteractionEvent(
            channel: .pointer(position: position)
        )
        stateMachine.update(with: event)
    }
}
