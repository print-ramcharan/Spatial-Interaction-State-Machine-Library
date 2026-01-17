# Spatial Interaction State Machine Library

> A deterministic state machine framework for visionOS that handles multi-modal inputs (gaze, gesture, head pose, accessibility) with built-in conflict resolution.

## Vision
In spatial computing, a single user interaction often involves multiple conflicting or concurrent inputs—eye gaze, hand gestures, head direction, and voice commands. This library provides the infrastructure to model these interactions as a formal state machine, ensuring deterministic behavior and preventing race conditions or "impossible" UI states.

## Key Features
- **Multi-Modal Input Fusion**: Unified event stream for Gaze, Hand, Pointer, and Accessibility inputs.
- **Deterministic State Machine**: Formally verified transitions (e.g., `Idle` -> `Targeting` -> `Engaging`).
- **Conflict Resolution**: Priority algorithms to decide "who wins" when inputs conflict (e.g., Accessibility > Hand Gesture).
- **SwiftUI Integration**: Drop-in modifiers to make views responsive to the unified spatial state.

## Technical Approach
This project focuses on the *systems* side of spatial computing:
1.  **Input Normalization**: Converting raw system events into a unified `InputChannel` enum.
2.  **State Logic**: Encapsulating interaction rules in a central `StateMachine` class.
3.  **Performance**: optimized for high-frequency updates (running on every frame).

## Usage
*Documentation coming soon.*
