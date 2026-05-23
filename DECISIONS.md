# DECISIONS

Architecture and product decisions for `swift-agent-spinners`. Latest first. Reversed decisions get a "Superseded by" line and a new entry — never delete.

---

## 2026-05-23 — Public API: enum-driven view + typed convenience views

**Status:** Accepted

**Context.** The source library `expo-agent-spinners` exports 54 typed React components (`DotsSpinner`, `WaveSpinner`, …). For SwiftUI we have two ergonomic options:

1. Enum-driven: a single `Spinner(.dots)` view switchable at runtime
2. Typed views: 54 separate views matching the RN names 1:1

**Decision.** Ship both:

- `Spinner(style: .dots, size: 24, color: .white)` — runtime-switchable, ideal for theme/picker UIs and the example app's grid showcase.
- `DotsSpinner()`, `WaveSpinner()`, … — 1:1 parity with the RN library so a port from RN to SwiftUI keeps grep-ability of component names.

Both surfaces share one underlying `SpinnerView` that reads frames from a registry keyed by `SpinnerStyle`.

**Trade-off.** ~54 small wrapper structs. Each is ~5 lines so the maintenance cost is low and the parity benefit is high.

**Implication.** Adding a new spinner means: add a case to `SpinnerStyle`, register frames+interval in the registry, add a typed wrapper. No third surface to keep in sync.

---

## 2026-05-23 — Animation driver: `Timer` + `@State` index, no `TimelineView`

**Status:** Accepted

**Context.** SwiftUI offers `TimelineView(.periodic(...))` for time-driven views, but it's tricky to pause off-screen and intervals between frames in this library are non-uniform across spinners (most are 80–100ms, some are 60ms or 150ms).

**Decision.** Each spinner uses a `Timer.publish(every:on:in:)` driven by `.onAppear` / `.onDisappear`, mutating a `@State var frameIndex: Int`. Identical mental model to the RN `setInterval` source, and pauses correctly when the view disappears.

**Trade-off.** One Timer per visible spinner. With 54 spinners on the example grid that's 54 timers — acceptable for a demo, and real-world usage shows 1–3 spinners at a time.

**Implication.** No reliance on iOS 17 `.onChange(of: timeline.date)` patterns. Floor stays at iOS 16 / macOS 13.

---

## 2026-05-23 — Platform floor: iOS 16, macOS 13, tvOS 16, watchOS 9, visionOS 1

**Status:** Accepted

**Context.** The library uses only `Text`, `View`, `Timer`, `@State`. None of these need iOS 17+ APIs.

**Decision.** Set the SPM floor to the lowest version where SwiftUI is mature and `Text` rendering is stable across platforms.

**Trade-off.** Drops support for iOS 15 and earlier. Apple Developer Academy projects target iOS 16+ already, and pinning iOS 15 would force `if #available` checks for newer SwiftUI conveniences down the line.

**Implication.** README states the floor. CI runs `swift build` and `swift test` on the latest stable Xcode and a matrix that includes the minimum.

---

## 2026-05-23 — Project scope: SPM library + iOS Example app, no CocoaPods

**Status:** Accepted

**Context.** The user asked for "SPM and an example app showcasing different kind of loader". CocoaPods is in maintenance mode and SPM is the default for new SwiftUI libraries.

**Decision.** SPM-only distribution. The example app lives at `Example/AgentSpinnersExample.xcodeproj` and consumes the library via a local SPM dependency.

**Trade-off.** No Carthage / CocoaPods users, but those communities have largely migrated to SPM.

**Implication.** Future Carthage support would require adding a `.xcodeproj` for the library itself. We don't pre-empt that.
