import SwiftUI

/// A terminal-style text spinner that animates through a fixed sequence of
/// glyphs from ``SpinnerRegistry``.
///
/// ```swift
/// Spinner(style: .dots, size: 24, color: .white)
///     .frame(width: 40, height: 40)
/// ```
///
/// The spinner allocates one `Timer` while visible. Timers are invalidated
/// in `.onDisappear`, so off-screen spinners do not consume the run loop.
public struct Spinner: View {
    public let style: SpinnerStyle
    public var size: CGFloat
    public var color: Color

    public init(style: SpinnerStyle, size: CGFloat = 24, color: Color = .white) {
        self.style = style
        self.size = size
        self.color = color
    }

    public var body: some View {
        let entry = SpinnerRegistry.frames(for: style)
        return _SpinnerCore(
            frames: entry.frames,
            interval: entry.interval,
            size: size,
            color: color
        )
    }
}

private struct _SpinnerCore: View {
    let frames: [String]
    let interval: TimeInterval
    let size: CGFloat
    let color: Color

    @State private var frameIndex: Int = 0
    @State private var timer: Timer?

    var body: some View {
        Text(frames.isEmpty ? "" : frames[frameIndex % frames.count])
            .font(.system(size: size))
            .foregroundColor(color)
            .multilineTextAlignment(.center)
            .lineSpacing(size * 0.3)
            .onAppear { start() }
            .onDisappear { stop() }
    }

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

    private func stop() {
        timer?.invalidate()
        timer = nil
    }
}
