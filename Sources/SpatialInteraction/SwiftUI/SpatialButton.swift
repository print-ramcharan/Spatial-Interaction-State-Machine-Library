import SwiftUI

public struct SpatialButton: View {
    @Environment(\.spatialStateMachine) var stateMachine
    let title: String
    let action: () -> Void
    let id: UUID = UUID() // The ID this button represents in the spatial world
    
    public init(title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
    
    public var body: some View {
        // Observe the state machine for changes related to this button
        let isTargeted = isTargeted(state: stateMachine.currentState)
        let isPressed = isPressed(state: stateMachine.currentState)
        
        Text(title)
            .padding()
            .background(isPressed ? Color.green : (isTargeted ? Color.blue : Color.gray))
            .cornerRadius(12)
            .scaleEffect(isPressed ? 0.95 : (isTargeted ? 1.1 : 1.0))
            .animation(.spring(), value: stateMachine.currentState)
    }
    
    private func isTargeted(state: InteractionState) -> Bool {
        if case .targeting(let objectID) = state, objectID == id { return true }
        if case .engaging(let objectID, _) = state, objectID == id { return true }
        return false
    }
    
    private func isPressed(state: InteractionState) -> Bool {
        if case .manipulating(let objectID) = state, objectID == id { return true }
        return false
    }
}

/*
#Preview {
    SpatialButton(title: "Spatial Button", action: {})
        .spatialInteractionRoot(stateMachine: SpatialStateMachine())
        .padding()
}
*/
