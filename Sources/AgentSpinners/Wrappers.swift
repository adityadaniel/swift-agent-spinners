import SwiftUI

// MARK: - Braille (32)

/// Classic Braille rotating dots.
public struct DotsSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots, size: size, color: color)
    }
}

/// Braille rotating dots — variant 2.
public struct Dots2Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots2, size: size, color: color)
    }
}

/// Braille rotating dots — variant 3.
public struct Dots3Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots3, size: size, color: color)
    }
}

/// Braille rotating dots — variant 4.
public struct Dots4Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots4, size: size, color: color)
    }
}

/// Braille rotating dots — variant 5.
public struct Dots5Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots5, size: size, color: color)
    }
}

/// Braille rotating dots — variant 6.
public struct Dots6Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots6, size: size, color: color)
    }
}

/// Braille rotating dots — variant 7.
public struct Dots7Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots7, size: size, color: color)
    }
}

/// Braille rotating dots — variant 8.
public struct Dots8Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots8, size: size, color: color)
    }
}

/// Braille rotating dots — variant 9.
public struct Dots9Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots9, size: size, color: color)
    }
}

/// Braille rotating dots — variant 10.
public struct Dots10Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots10, size: size, color: color)
    }
}

/// Braille rotating dots — variant 11.
public struct Dots11Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots11, size: size, color: color)
    }
}

/// Braille rotating dots — variant 12.
public struct Dots12Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots12, size: size, color: color)
    }
}

/// Braille rotating dots — variant 13.
public struct Dots13Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots13, size: size, color: color)
    }
}

/// Braille rotating dots — variant 14.
public struct Dots14Spinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dots14, size: size, color: color)
    }
}

/// Braille hourglass — sand falling animation.
public struct SandSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .sand, size: size, color: color)
    }
}

/// Braille bouncing dot.
public struct BounceSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .bounce, size: size, color: color)
    }
}

/// Braille dots travelling along a circular path.
public struct DotsCircleSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dotsCircle, size: size, color: color)
    }
}

/// Braille wave pattern.
public struct WaveSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .wave, size: size, color: color)
    }
}

/// Braille scanning bar.
public struct ScanSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .scan, size: size, color: color)
    }
}

/// Braille falling rain.
public struct RainSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .rain, size: size, color: color)
    }
}

/// Braille pulsing block.
public struct PulseSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .pulse, size: size, color: color)
    }
}

/// Braille snake winding through cells.
public struct SnakeSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .snake, size: size, color: color)
    }
}

/// Braille sparkling pattern.
public struct SparkleSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .sparkle, size: size, color: color)
    }
}

/// Braille cascading diagonal stream.
public struct CascadeSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .cascade, size: size, color: color)
    }
}

/// Braille rising columns.
public struct ColumnsSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .columns, size: size, color: color)
    }
}

/// Braille orbiting dot.
public struct OrbitSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .orbit, size: size, color: color)
    }
}

/// Braille breathing — expand and contract.
public struct BreatheSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .breathe, size: size, color: color)
    }
}

/// Braille horizontal wave rows.
public struct WaveRowsSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .waveRows, size: size, color: color)
    }
}

/// Braille checkerboard flicker.
public struct CheckerboardSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .checkerboard, size: size, color: color)
    }
}

/// Braille double-helix twist.
public struct HelixSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .helix, size: size, color: color)
    }
}

/// Braille fill sweep — fade in and out.
public struct FillSweepSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .fillSweep, size: size, color: color)
    }
}

/// Braille diagonal swipe.
public struct DiagSwipeSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .diagSwipe, size: size, color: color)
    }
}

// MARK: - ASCII (15)

/// ASCII spinner — letter rotation through d/q/p/b.
public struct DqpbSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .dqpb, size: size, color: color)
    }
}

/// Minimal ASCII rolling line.
public struct RollingLineSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .rollingLine, size: size, color: color)
    }
}

/// ASCII three-dot ellipsis.
public struct SimpleDotsSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .simpleDots, size: size, color: color)
    }
}

/// ASCII three-dot ellipsis that scrolls.
public struct SimpleDotsScrollingSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .simpleDotsScrolling, size: size, color: color)
    }
}

/// ASCII rotating arc.
public struct ArcSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .arc, size: size, color: color)
    }
}

/// ASCII inflating balloon.
public struct BalloonSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .balloon, size: size, color: color)
    }
}

/// ASCII rotating circle halves.
public struct CircleHalvesSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .circleHalves, size: size, color: color)
    }
}

/// ASCII rotating circle quarters.
public struct CircleQuartersSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .circleQuarters, size: size, color: color)
    }
}

/// ASCII traveling point.
public struct PointSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .point, size: size, color: color)
    }
}

/// ASCII square corners rotating.
public struct SquareCornersSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .squareCorners, size: size, color: color)
    }
}

/// ASCII two-state toggle.
public struct ToggleSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .toggle, size: size, color: color)
    }
}

/// ASCII rotating triangle.
public struct TriangleSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .triangle, size: size, color: color)
    }
}

/// ASCII bar that grows horizontally.
public struct GrowHorizontalSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .growHorizontal, size: size, color: color)
    }
}

/// ASCII bar that grows vertically.
public struct GrowVerticalSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .growVertical, size: size, color: color)
    }
}

/// ASCII shaded noise.
public struct NoiseSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .noise, size: size, color: color)
    }
}

// MARK: - Arrows (2)

/// Rotating arrow.
public struct ArrowSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .arrow, size: size, color: color)
    }
}

/// Rotating double arrow.
public struct DoubleArrowSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .doubleArrow, size: size, color: color)
    }
}

// MARK: - Emoji (6)

/// Animated heart cycling through colors. The `color` prop has no visual
/// effect — emoji glyphs ignore SwiftUI's `foregroundColor`.
public struct HeartsSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .hearts, size: size, color: color)
    }
}

/// Animated clock face. The `color` prop has no visual effect — emoji
/// glyphs ignore SwiftUI's `foregroundColor`.
public struct ClockSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .clock, size: size, color: color)
    }
}

/// Spinning earth. The `color` prop has no visual effect — emoji glyphs
/// ignore SwiftUI's `foregroundColor`.
public struct EarthSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .earth, size: size, color: color)
    }
}

/// Cycling moon phases. The `color` prop has no visual effect — emoji
/// glyphs ignore SwiftUI's `foregroundColor`.
public struct MoonSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .moon, size: size, color: color)
    }
}

/// Animated speaker volume. The `color` prop has no visual effect — emoji
/// glyphs ignore SwiftUI's `foregroundColor`.
public struct SpeakerSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .speaker, size: size, color: color)
    }
}

/// Cycling weather conditions. The `color` prop has no visual effect —
/// emoji glyphs ignore SwiftUI's `foregroundColor`.
public struct WeatherSpinner: View {
    public var size: CGFloat
    public var color: Color
    public init(size: CGFloat = 24, color: Color = .white) {
        self.size = size
        self.color = color
    }
    public var body: some View {
        Spinner(style: .weather, size: size, color: color)
    }
}
