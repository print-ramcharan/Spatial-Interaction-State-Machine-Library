# Spatial Interaction State Machine Library

> **Framework Level Infrastructure for visionOS**
> A deterministic state machine that handles multi-modal inputs (Gaze, Gestures, Accessibility) with built-in conflict resolution.

---

## 🎯 The Problem
In spatial computing, a single interaction is rarely just "one click". It is a fusion of:
- **Eye Gaze** (Where am I looking?)
- **Hand Gestures** (Are my fingers pinched?)
- **Intent** (Did I mean to pinch *that*?)
- **Accessibility** (Voice Control overrides).

Managing this with simple booleans (`isHovered`, `isClicked`) leads to **race conditions** and **impossible states** (e.g., being "clicked" without being "hovered").

## 🛠️ The Solution
This library provides a **Formal State Machine** that enforces valid transitions.

`Idle` → `Targeting` → `Engaging` → `Manipulating` → `Committed`

It acts as the "Brain" of the UI, accepting raw input streams and emitting a clean, unified State.

### Key Features
- **Multi-Modal Input Fusion**: Unifies Gaze, Hand, Pointer, and Accessibility inputs.
- **Deterministic Logic**: Formally verified transitions (impossible to enter `Manipulating` without `Engaging`).
- **Conflict Resolution**: Accessibility inputs always win (Priority System).
- **SwiftUI Integration**: Drop-in `Environment` support.

---

## 🚀 Usage

### 1. Running the CLI Verification
I have included a Command-Line Interface (CLI) demo to visualize the state machine in real-time without needing the heavy visionOS Simulator.

```bash
swift run CLI_Demo
```

**Expected Output:**
```text
[Current State]: idle
--> User looks at object
[Current State]: targeting
--> User pinches hand
[Current State]: engaging
...
```

### 2. SwiftUI Integration
For native app development, use the provided modifiers:

```swift
SpatialButton(title: "Confirm") {
    print("Clicked!")
}
.spatialInteractionRoot(stateMachine: SpatialStateMachine())
```

*(Note: Xcode Previews are available in `Sources/SpatialInteraction/SwiftUI/SpatialButton.swift`)*

---

## 📂 Architecture

For a deep dive into the technical decisions and code structure, please see:

- [**Implementation Plan**](IMPLEMENTATION_PLAN.md): Protocol design & initial mapping.
- [**Walkthrough**](WALKTHROUGH.md): Component breakdown & verification results.

---

## 🧪 Verification
The project includes a suite of Unit Tests covering:
- ✅ State Transition Logic
- ✅ Priority Conflict Resolution
- ✅ Gesture Lifecycle (Began -> Changed -> Ended)

Run tests with:
```bash
swift test
```

---

_Built with Swift 5.9 for visionOS, iOS, and macOS._
