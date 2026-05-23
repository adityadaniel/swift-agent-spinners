# swift-agent-spinners

54 terminal-style text spinners for SwiftUI — Braille, ASCII, arrows, emoji. Lightweight, zero native dependencies, just `Text` + a `Timer`.

> Swift port of [expo-agent-spinners](https://github.com/Eronred/expo-agent-spinners) by [@eronred](https://github.com/eronred).

**Status:** 🚧 In progress. See `DECISIONS.md` for architecture and tracked work in [Linear](https://linear.app).

## Install (SPM)

```swift
.package(url: "https://github.com/adityadaniel/swift-agent-spinners.git", from: "1.0.0")
```

Then add `AgentSpinners` to your target.

## Usage

```swift
import SwiftUI
import AgentSpinners

struct LoadingView: View {
    var body: some View {
        // Enum-driven, switchable at runtime
        Spinner(style: .dots, size: 24, color: .white)
            .frame(width: 40, height: 40)

        // Or use the typed convenience view
        DotsSpinner(size: 24, color: .white)
            .frame(width: 40, height: 40)
    }
}
```

## Platforms

iOS 16+, macOS 13+, tvOS 16+, watchOS 9+, visionOS 1+.

## License

MIT
