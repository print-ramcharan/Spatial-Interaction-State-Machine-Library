import XCTest
import Spatial
@testable import SpatialInteraction

final class SpatialInteractionTests: XCTestCase {
    
    func testInitialState() {
        let machine = SpatialStateMachine()
        XCTAssertEqual(machine.currentState, .idle)
    }
    
    func testGazeTargetingTransition() {
        let machine = SpatialStateMachine()
        let fusion = InputFusionEngine(stateMachine: machine)
        
        // Simulate high confidence gaze
        fusion.updateGaze(origin: Point3D(x: 0, y: 0, z: 0), direction: Vector3D(x: 0, y: 0, z: 1), confidence: 0.9)
        
        if case .targeting = machine.currentState {
            XCTAssertTrue(true)
        } else {
            XCTFail("State should be targeting, but is \(machine.currentState)")
        }
    }
    
    func testAccessibilityPriority() {
        let machine = SpatialStateMachine()
        let fusion = InputFusionEngine(stateMachine: machine)
        
        // Determine targeting state
        fusion.updateGaze(origin: Point3D.zero, direction: Vector3D(x: 0, y: 0, z: 1), confidence: 0.9)
        
        // Accessibility Select should commit immediately
        fusion.triggerSwitch(.select)
        
        if case .committed = machine.currentState {
            XCTAssertTrue(true)
        } else {
            XCTFail("State should be committed due to accessibility override, but is \(machine.currentState)")
        }
    }
    
    func testGestureFlow() {
        let machine = SpatialStateMachine()
        let fusion = InputFusionEngine(stateMachine: machine)
        
        // 1. Target
        fusion.updateGaze(origin: Point3D.zero, direction: Vector3D(x: 0, y: 0, z: 1), confidence: 0.9)
        
        // Capture the object ID if possible, or we just trust the flow for this test
        guard case .targeting(let id) = machine.currentState else {
             XCTFail("Not targeting")
             return
        }
        
        // 2. Pinch to Engage
        fusion.updateGesture(.pinch, phase: .began)
        if case .engaging(let engageId, _) = machine.currentState {
            XCTAssertEqual(id, engageId)
        } else {
            XCTFail("Should be engaging")
        }
        
        // 3. Move to Manipulate
        fusion.updateGesture(.pinch, phase: .changed)
        if case .manipulating(let manipulateId) = machine.currentState {
             XCTAssertEqual(id, manipulateId)
        } else {
            XCTFail("Should be manipulating")
        }
        
        // 4. End to Commit
        fusion.updateGesture(.pinch, phase: .ended)
        if case .committed(let commitId) = machine.currentState {
             XCTAssertEqual(id, commitId)
        } else {
            XCTFail("Should be committed")
        }
    }
}
