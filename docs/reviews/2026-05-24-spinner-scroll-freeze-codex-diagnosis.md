# AgentSpinners Scroll Freeze Diagnosis

## Root cause

`Sources/AgentSpinners/Spinner.swift` drives each `_SpinnerCore` by mutating `@State private var frameIndex` from a repeating `Timer` started in `.onAppear` (`Spinner.swift:41-51`). In `HEAD`, `start()` uses `Timer.scheduledTimer(withTimeInterval:repeats:)` (`Spinner.swift:54-63` in `HEAD`), which schedules the timer on the current run loop in `.default` mode. While a SwiftUI `ScrollView`/UIKit scroll view is actively tracking a drag, the main run loop switches into a tracking mode, so default-mode timers are not serviced. No timer fire means no `frameIndex` mutation, so SwiftUI receives no invalidation for the `Text` at `Spinner.swift:45`; every spinner appears frozen until tracking ends and the run loop returns to default mode. The example reproduces it because `Example/AgentSpinnersExample/ContentView.swift:85-94` puts 55 `SpinnerCell` views in a `LazyVGrid` inside a vertical `ScrollView`, and each cell embeds a `Spinner` at `Example/AgentSpinnersExample/SpinnerCell.swift:15-16`.

## Recommended fix

The working-tree change is directionally correct: create the `Timer` manually and add it to the main run loop in `.common` modes instead of using `scheduledTimer`. I would keep that fix, but remove the extra `DispatchQueue.main.async` hop because the timer callback is already running on the main run-loop thread.

File: `Sources/AgentSpinners/Spinner.swift`

Before:

```swift
private func start() {
    stop()
    guard !frames.isEmpty, interval > 0 else { return }
    let count = frames.count
    timer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { _ in
        DispatchQueue.main.async {
            frameIndex = (frameIndex &+ 1) % count
        }
    }
}
```

After:

```swift
private func start() {
    stop()
    guard !frames.isEmpty, interval > 0 else { return }
    let count = frames.count
    let timer = Timer(timeInterval: interval, repeats: true) { _ in
        frameIndex = (frameIndex &+ 1) % count
    }
    RunLoop.main.add(timer, forMode: .common)
    self.timer = timer
}
```

The current diff uses `RunLoop.main.add(t, forMode: .common)` at `Spinner.swift:66`, which is the root fix and should stop the freeze. The only issue in that diff is the redundant `DispatchQueue.main.async` at `Spinner.swift:62-64`; it is not needed for thread safety and can delay/coalesce the actual state mutation behind other main-queue work.

## Why it works

Run loops only service the sources, observers, and timers registered for the active mode. `Timer.scheduledTimer` registers in `.default`, so a touch-tracking scroll loop does not monitor that timer. `.common` is a pseudo-mode for all modes in the run loop's common-mode set; on iOS, scroll tracking participates in that common set. Adding the timer with `RunLoop.main.add(timer, forMode: .common)` makes the same timer eligible to fire both while the UI is idle/default and while a `ScrollView` is tracking a drag. Each fire mutates `frameIndex`, SwiftUI invalidates `_SpinnerCore`, and the `Text` frame selection at `Spinner.swift:45` continues changing during the pan gesture instead of waiting for scrolling to settle.

## Related pitfalls

There is one timer per visible spinner. The example grid therefore runs up to 55 repeating timers at 50-250 ms intervals, which can mean hundreds of SwiftUI invalidations per second while scrolling. `.common` fixes the freeze, but it also means those invalidations now compete with scroll rendering, so this can trade a frozen animation for possible scroll jank on slower devices.

`start()` already calls `stop()` first (`Spinner.swift:54-55`), so repeated `.onAppear` events should not create duplicate timers for the same `_SpinnerCore` state. `stop()` invalidates and nils the reference (`Spinner.swift:70-73`), which is the correct cleanup for a run-loop-retained timer.

The cleanup depends on SwiftUI calling `.onDisappear`, not on `LazyVGrid` deallocation. Lazy stacks and grids are not UIKit-style reuse pools; they can retain view state for cells that have been visited, and they may create content ahead of the viewport. When a spinner actually leaves the rendered hierarchy, `.onDisappear` should invalidate its timer; when it appears again, `.onAppear` starts a fresh timer. If SwiftUI keeps a cell alive or preloads it, the timer may run even when the cell is not meaningfully visible.

The timer captures `count` and `interval` from `start()`. If a parent changes `Spinner(style:)` while the same `_SpinnerCore` identity remains on screen, `.onAppear` will not run again, so the timer can keep the old interval and modulo count. The current example avoids that by keying cells by `SpinnerStyle` in `ForEach(visibleStyles, id: \.self)` (`ContentView.swift:87-90`), but a standalone `Spinner(style: selectedStyle)` could hit it. A production fix should restart on `frames` or `interval` changes, or give `_SpinnerCore` identity tied to `style`.

The project documentation is stale: `DECISIONS.md:35` says the implementation uses `Timer.publish(every:on:in:)`, but the source uses `Timer` directly. That note should be updated when the source fix lands.

## Alternative approaches

`Timer` in `.common` is the smallest fix. It preserves the current iOS 16 deployment target (`Package.swift:6-11`), keeps explicit start/stop lifecycle control, and can support per-style intervals directly. Its downside is lifecycle bookkeeping and one run-loop timer per visible spinner.

`TimelineView(.periodic(from:by:))` is the more idiomatic SwiftUI approach for a view whose content is a pure function of time. The spinner can compute its frame index from `context.date`, which removes `@State`, avoids leaked timers, naturally skips missed frames instead of replaying every delayed tick, and lets SwiftUI coalesce timeline updates. The tradeoff is less exact ownership over scheduling and cadence: SwiftUI may throttle timeline updates based on platform, visibility, power state, or cadence, and each style's interval has to be represented as a periodic schedule or a custom `TimelineSchedule`. For this package's fixed per-style intervals, `TimelineView` is a good longer-term direction.

`phaseAnimator`/keyframe APIs are less appropriate here. They are good for animating continuous visual properties or multi-step transforms, but these spinners are discrete text-frame sequences and the package supports iOS 16. Using phase animation would raise the platform floor to iOS 17 and still would not be as direct as a time-derived frame index.

RECOMMEND: Replace `Timer.scheduledTimer` in `Sources/AgentSpinners/Spinner.swift` with a manually scheduled main-run-loop `Timer` added for `.common` modes, and update `frameIndex` directly in that callback.
