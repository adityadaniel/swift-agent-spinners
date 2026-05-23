# AgentSpinners

55 terminal-style text spinners for SwiftUI, ported from [`expo-agent-spinners`](https://github.com/Eronred/expo-agent-spinners).

<p align="center">
  <img src="Example/demo.gif" alt="AgentSpinners demo" width="540" />
</p>

## Inspiration & Credits

A Swift port of [`expo-agent-spinners`](https://github.com/Eronred/expo-agent-spinners) by [@eronred](https://github.com/eronred), which itself draws inspiration from [vyfor/rattles](https://github.com/vyfor/rattles). All 55 frame sequences trace back to those projects — this library reimplements them on top of SwiftUI's `Text` and a single `Timer`, with no native dependencies.

## Requirements

- iOS 16+, macOS 13+, tvOS 16+, watchOS 9+, visionOS 1+
- Swift 5.9+
- Xcode 15+

## Installation

### Xcode

File → Add Package Dependencies… → paste:

```
https://github.com/adityadaniel/swift-agent-spinners
```

### Package.swift

```swift
dependencies: [
    .package(url: "https://github.com/adityadaniel/swift-agent-spinners", from: "1.0.0")
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "AgentSpinners", package: "swift-agent-spinners")
    ])
]
```

## Usage

Two equivalent APIs — pick whichever reads better at the call site.

```swift
import SwiftUI
import AgentSpinners

// Enum-driven API — switch styles at runtime
Spinner(style: .dots, size: 24, color: .white)
    .frame(width: 40, height: 40)

// Typed convenience API — parity with the RN library
DotsSpinner(size: 24, color: .white)
    .frame(width: 40, height: 40)
```

## Container sizing

Spinner frames are 1 to 4 characters wide. Pick a `frame(width:height:)` that fits the widest frame so the surrounding layout doesn't jump as the animation cycles.

| Frame width | Suggested frame side |
|---|---|
| 1 char (e.g. `.dots`, `.arc`) | 40 |
| 2 chars (e.g. `.simpleDotsScrolling`) | 64 |
| 3–4 chars (e.g. `.bounce`, `.fillSweep`) | 80–96 |

## Props

The `Spinner` view accepts:

| Prop | Type | Default | Description |
|---|---|---|---|
| `style` | `SpinnerStyle` | required | One of 55 cases (see tables below) |
| `size` | `CGFloat` | `24` | Font size in points |
| `color` | `Color` | `.white` | Text color (no-op for emoji styles) |

## Available Spinners

### Braille (32)

Unicode braille glyphs — best on monospace fonts.

| Type | Enum case | Raw value |
|---|---|---|
| `DotsSpinner` | `.dots` | `dots` |
| `Dots2Spinner` | `.dots2` | `dots2` |
| `Dots3Spinner` | `.dots3` | `dots3` |
| `Dots4Spinner` | `.dots4` | `dots4` |
| `Dots5Spinner` | `.dots5` | `dots5` |
| `Dots6Spinner` | `.dots6` | `dots6` |
| `Dots7Spinner` | `.dots7` | `dots7` |
| `Dots8Spinner` | `.dots8` | `dots8` |
| `Dots9Spinner` | `.dots9` | `dots9` |
| `Dots10Spinner` | `.dots10` | `dots10` |
| `Dots11Spinner` | `.dots11` | `dots11` |
| `Dots12Spinner` | `.dots12` | `dots12` |
| `Dots13Spinner` | `.dots13` | `dots13` |
| `Dots14Spinner` | `.dots14` | `dots14` |
| `SandSpinner` | `.sand` | `sand` |
| `BounceSpinner` | `.bounce` | `bounce` |
| `DotsCircleSpinner` | `.dotsCircle` | `dots_circle` |
| `WaveSpinner` | `.wave` | `wave` |
| `ScanSpinner` | `.scan` | `scan` |
| `RainSpinner` | `.rain` | `rain` |
| `PulseSpinner` | `.pulse` | `pulse` |
| `SnakeSpinner` | `.snake` | `snake` |
| `SparkleSpinner` | `.sparkle` | `sparkle` |
| `CascadeSpinner` | `.cascade` | `cascade` |
| `ColumnsSpinner` | `.columns` | `columns` |
| `OrbitSpinner` | `.orbit` | `orbit` |
| `BreatheSpinner` | `.breathe` | `breathe` |
| `WaveRowsSpinner` | `.waveRows` | `waverows` |
| `CheckerboardSpinner` | `.checkerboard` | `checkerboard` |
| `HelixSpinner` | `.helix` | `helix` |
| `FillSweepSpinner` | `.fillSweep` | `fillsweep` |
| `DiagSwipeSpinner` | `.diagSwipe` | `diagswipe` |

### ASCII (15)

Plain ASCII and basic Unicode shapes — readable in any font.

| Type | Enum case | Raw value |
|---|---|---|
| `DqpbSpinner` | `.dqpb` | `dqpb` |
| `RollingLineSpinner` | `.rollingLine` | `rolling_line` |
| `SimpleDotsSpinner` | `.simpleDots` | `simple_dots` |
| `SimpleDotsScrollingSpinner` | `.simpleDotsScrolling` | `simple_dots_scrolling` |
| `ArcSpinner` | `.arc` | `arc` |
| `BalloonSpinner` | `.balloon` | `balloon` |
| `CircleHalvesSpinner` | `.circleHalves` | `circle_halves` |
| `CircleQuartersSpinner` | `.circleQuarters` | `circle_quarters` |
| `PointSpinner` | `.point` | `point` |
| `SquareCornersSpinner` | `.squareCorners` | `square_corners` |
| `ToggleSpinner` | `.toggle` | `toggle` |
| `TriangleSpinner` | `.triangle` | `triangle` |
| `GrowHorizontalSpinner` | `.growHorizontal` | `grow_horizontal` |
| `GrowVerticalSpinner` | `.growVertical` | `grow_vertical` |
| `NoiseSpinner` | `.noise` | `noise` |

### Arrows (2)

Directional cursor cycles.

| Type | Enum case | Raw value |
|---|---|---|
| `ArrowSpinner` | `.arrow` | `arrow` |
| `DoubleArrowSpinner` | `.doubleArrow` | `double_arrow` |

### Emoji (6)

Color emoji — `color` is ignored since glyphs supply their own palette.

| Type | Enum case | Raw value |
|---|---|---|
| `HeartsSpinner` | `.hearts` | `hearts` |
| `ClockSpinner` | `.clock` | `clock` |
| `EarthSpinner` | `.earth` | `earth` |
| `MoonSpinner` | `.moon` | `moon` |
| `SpeakerSpinner` | `.speaker` | `speaker` |
| `WeatherSpinner` | `.weather` | `weather` |

Total: 32 + 15 + 2 + 6 = **55**.

## Examples

```swift
// Emoji spinner — color arg is ignored
HeartsSpinner(size: 28)
    .frame(width: 48, height: 48)

// ASCII spinner — pairs well with terminal-styled UI
ArcSpinner(size: 20, color: .secondary)
    .frame(width: 40, height: 40)

// Braille spinner with a custom tint
DotsSpinner(size: 32, color: .green)
    .frame(width: 48, height: 48)
```

## Demo App

A SwiftUI sample showcasing all 55 spinners lives in [`Example/`](Example/).

<p align="center">
  <img src="Example/screenshot.png" alt="AgentSpinners example app" width="320" />
</p>

```bash
cd Example
xcodegen generate
open AgentSpinnersExample.xcodeproj
```

## Why text-based?

- Streams cleanly with AI agent token output
- Composes with terminal-style and CLI-inspired UIs
- Lightweight loading state without raster assets
- Plays nice with monospace layouts and SwiftUI text styling

## License

MIT — © 2026 Daniel Aditya Istyana (Swift port). Original `expo-agent-spinners` © Eron Salling. See [LICENSE](LICENSE).

## Contributing

PRs welcome. Run `swift test` before pushing, and follow the patterns documented in [`DECISIONS.md`](DECISIONS.md) — especially the rule that frame data lives in a single registry and convenience views are thin wrappers over `Spinner`.
