import Foundation
import SpatialInteraction
import Spatial

// Simple CLI Visualizer for the State Machine
print("--- Spatial Interaction State Machine Demo ---")
print("Initializing Engine...")

let machine = SpatialStateMachine()
let engine = InputFusionEngine(stateMachine: machine)

// Helper to print state
func printState() {
    print("\n[Current State]: \(machine.currentState)")
}

// 1. Idle
printState()

// 2. Simulate Gaze
print("\n--> User looks at object (Confidence: 100%)")
engine.updateGaze(origin: Point3D.zero, direction: Vector3D(x: 0, y: 0, z: 1), confidence: 1.0)
printState() // Should be Targeting

// 3. Simulate Pinch (Start)
print("\n--> User pinches hand (Phase: Began)")
engine.updateGesture(.pinch, phase: .began)
printState() // Should be Engaging

// 4. Simulate Pinch (Move)
print("\n--> User drags hand (Phase: Changed)")
engine.updateGesture(.pinch, phase: .changed)
printState() // Should be Manipulating

// 5. Simulate Release
print("\n--> User releases pinch (Phase: Ended)")
engine.updateGesture(.pinch, phase: .ended)
printState() // Should be Committed

print("\n--- Demo Complete ---")
