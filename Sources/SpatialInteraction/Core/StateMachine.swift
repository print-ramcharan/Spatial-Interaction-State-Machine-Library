import Foundation
import Observation

/// The core state machine that manages spatial interaction states.
@Observable
public final class SpatialStateMachine {
    /// The current state of the interaction.
    public private(set) var currentState: InteractionState = .idle
    
    /// The history of state transitions for debugging.
    public private(set) var stateHistory: [InteractionState] = []
    
    public init() {}
    
    /// Processes a new interaction event and updates the state.
    /// - Parameter event: The input event to process.
    public func update(with event: InteractionEvent) {
        let newState = nextState(for: event, current: currentState)
        
        if newState != currentState {
            print("State Transition: \(currentState) -> \(newState) [Trigger: \(event.channel)]")
            transition(to: newState)
        }
    }
    
    /// Internal transition handler.
    private func transition(to newState: InteractionState) {
        stateHistory.append(currentState)
        if stateHistory.count > 50 { stateHistory.removeFirst() }
        currentState = newState
    }
    
    /// Determines the next state based on the current state and input event.
    /// This is where the core logic and conflict resolution happen.
    private func nextState(for event: InteractionEvent, current: InteractionState) -> InteractionState {
        // PRIORITY RULE: Accessibility inputs always override current state logic for immediate actions
        if case .accessibility(let control) = event.channel {
            return handleAccessibilityInput(control, current: current)
        }
        
        switch current {
        case .idle:
            return handleIdleState(event: event)
            
        case .targeting(let objectID):
            return handleTargetingState(event: event, objectID: objectID)
            
        case .engaging(let objectID, let depth):
            return handleEngagingState(event: event, objectID: objectID, depth: depth)
            
        case .manipulating(let objectID):
            return handleManipulatingState(event: event, objectID: objectID)
            
        case .committed:
            // Auto-reset to idle after commit (or could wait for specific release)
            return .idle
        }
    }
    
    // MARK: - State Handlers
    
    private func handleAccessibilityInput(_ control: SwitchControl, current: InteractionState) -> InteractionState {
        switch control {
        case .select:
            // If already targeting, commit. Otherwise, ignore or handle differently.
            if case .targeting(let id) = current {
                return .committed(objectID: id)
            }
            return current
        default:
            return current
        }
    }
    
    private func handleIdleState(event: InteractionEvent) -> InteractionState {
        switch event.channel {
        case .gaze(_, _, let confidence):
            // Only transition if confidence is high enough
            // NOTE: In a real system, we'd need raycasting results here.
            // For this framework, we assume 'targeting' requires external hit-test validation.
            // But to demonstrate the flow, let's say if we get a high-confidence gaze, we enter targeting
            // (Simulated logic: In reality, we'd need an associated Object ID passed in the event or context)
            if confidence > 0.8 {
                return .targeting(objectID: UUID()) // Placeholder ID for demo
            }
            return .idle
            
        case .pointer(let position):
             return .targeting(objectID: UUID()) // Placeholder
            
        default:
            return .idle
        }
    }
    
    private func handleTargetingState(event: InteractionEvent, objectID: UUID) -> InteractionState {
        switch event.channel {
        case .gesture(let type, let phase):
            if type == .pinch && phase == .began {
                return .engaging(objectID: objectID, depth: 0.0)
            }
            return .targeting(objectID: objectID)
            
        case .gaze(_, _, let confidence):
            if confidence < 0.1 {
                return .idle // Lost focus
            }
            return .targeting(objectID: objectID)
            
        default:
            return .targeting(objectID: objectID)
        }
    }
    
    private func handleEngagingState(event: InteractionEvent, objectID: UUID, depth: Double) -> InteractionState {
        switch event.channel {
        case .gesture(let type, let phase):
            if type == .pinch {
                if phase == .changed {
                     return .manipulating(objectID: objectID)
                } else if phase == .ended {
                    return .committed(objectID: objectID)
                } else if phase == .cancelled {
                    return .targeting(objectID: objectID)
                }
            }
            return .engaging(objectID: objectID, depth: depth)
            
        default:
            return .engaging(objectID: objectID, depth: depth)
        }
    }
    
    private func handleManipulatingState(event: InteractionEvent, objectID: UUID) -> InteractionState {
        switch event.channel {
        case .gesture(let type, let phase):
            if type == .pinch && phase == .ended {
                return .committed(objectID: objectID)
            }
            if phase == .cancelled {
                return .targeting(objectID: objectID)
            }
            return .manipulating(objectID: objectID)
            
        default:
            return .manipulating(objectID: objectID)
        }
    }
}
