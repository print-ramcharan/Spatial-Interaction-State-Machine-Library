import SwiftUI

public struct SpatialStateMachineKey: EnvironmentKey {
    public static let defaultValue: SpatialStateMachine = SpatialStateMachine()
}

public extension EnvironmentValues {
    var spatialStateMachine: SpatialStateMachine {
        get { self[SpatialStateMachineKey.self] }
        set { self[SpatialStateMachineKey.self] = newValue }
    }
}

public struct SpatialInteractionRoot: ViewModifier {
    let stateMachine: SpatialStateMachine
    
    public init(stateMachine: SpatialStateMachine) {
        self.stateMachine = stateMachine
    }
    
    public func body(content: Content) -> some View {
        content
            .environment(\.spatialStateMachine, stateMachine)
    }
}

public extension View {
    func spatialInteractionRoot(stateMachine: SpatialStateMachine) -> some View {
        modifier(SpatialInteractionRoot(stateMachine: stateMachine))
    }
}
