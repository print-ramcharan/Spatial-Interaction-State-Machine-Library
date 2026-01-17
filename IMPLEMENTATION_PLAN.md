# Implementation Plan - Spatial Interaction State Machine Library

> [!NOTE]
> This project demonstrates platform-level thinking relevant to visionOS, focusing on a deterministic state machine for spatial interactions.

# Goal Description
Build a **deterministic state machine framework** for visionOS that handles multi-modal inputs (gaze, gesture, head pose, accessibility) with built-in conflict resolution. This is infrastructure code designed to show deep understanding of spatial computing challenges.

## User Review Required
- **Project Choice**: Confirmed to proceed with the State Machine.
- **Git Workflow**: Followed flow: New Feature -> New Branch -> Commit -> Merge.

## Proposed Changes

### Project Structure
- `SpatialInteractionStateMachine/` (Root)
    - `README.md`
    - `Package.swift` (Swift Package Manager setup)
    - `Sources/`
        - `SpatialInteraction/`
            - `Core/`
                - `InputChannel.swift` (Enums for Gaze, Gesture, etc.)
                - `InteractionState.swift` (State definitions)
                - `StateMachine.swift` (Logic engine)
            - `Fusion/`
                - `InputFusionEngine.swift` (Stream unifier)
            - `SwiftUI/`
                - `SpatialInteractionModifier.swift` (View modifiers)

### Core Types
#### [InputChannel.swift](Sources/SpatialInteraction/Core/InputChannel.swift)
- Define `InputChannel` enum with associated values (`gaze`, `gesture`, `accessibility`, `pointer`).
- Define `InteractionEvent` struct.

#### [InteractionState.swift](Sources/SpatialInteraction/Core/InteractionState.swift)
- Define `InteractionState` enum (`idle`, `targeting`, `engaging`, `manipulating`, `committed`).

### State Machine Logic
#### [StateMachine.swift](Sources/SpatialInteraction/Core/StateMachine.swift)
- Implement `SpatialStateMachine` class.
- Handle state transitions.
- Implement `update(with: InteractionEvent)` method.

## Verification Plan

### Automated Tests
- Create unit tests for state transitions (e.g., ensure `idle` -> `targeting` works with correct input, preventing invalid transitions).
- Test conflict resolution (e.g., Accessibility input builds priority over Gaze).

### Manual Verification
- Since valid visionOS simulator is not available, relied on unit tests and code structure verification.
- Created `CLI_Demo` that simulates events and prints state changes to the console to prove the logic works.
