import Foundation

/// Represents the distinct states of a spatial interaction.
public enum InteractionState: Equatable {
    /// The system is ready and waiting for input. No object is currently targeted.
    case idle
    
    /// The user is looking at or pointing towards an interactive object.
    /// - Parameters:
    ///   - objectID: The unique identifier of the potential target.
    case targeting(objectID: UUID)
    
    /// The user has started an interaction (e.g., pinch began) but hasn't committed or moved significantly.
    /// - Parameters:
    ///   - objectID: The unique identifier of the target.
    ///   - depth: The z-depth of the interaction for parallax effects.
    case engaging(objectID: UUID, depth: Double)
    
    /// The user is actively manipulating the object (e.g., dragging).
    /// - Parameters:
    ///   - objectID: The unique identifier of the target.
    ///   - translation: The current translation vector of the manipulation.
    case manipulating(objectID: UUID)
    
    /// The interaction has successfully completed (e.g., button press).
    case committed(objectID: UUID)
}
