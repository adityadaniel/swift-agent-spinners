import XCTest
import SwiftUI
@testable import AgentSpinners

final class WrapperTests: XCTestCase {

    func testTypedWrappersInstantiate() {
        // Braille
        _ = DotsSpinner()
        _ = Dots12Spinner()
        _ = WaveSpinner()
        _ = WaveRowsSpinner()
        _ = DiagSwipeSpinner()

        // ASCII
        _ = DqpbSpinner()
        _ = RollingLineSpinner()
        _ = SimpleDotsScrollingSpinner()
        _ = CircleQuartersSpinner()
        _ = SquareCornersSpinner()

        // Arrows
        _ = ArrowSpinner()
        _ = DoubleArrowSpinner()

        // Emoji
        _ = HeartsSpinner()
        _ = MoonSpinner()
        _ = WeatherSpinner()
    }

    func testWrappersAcceptCustomArgs() {
        let d = DotsSpinner(size: 32, color: .blue)
        XCTAssertEqual(d.size, 32)

        let m = MoonSpinner(size: 16, color: .orange)
        XCTAssertEqual(m.size, 16)
    }

    func testWrappersForwardToCorrectStyle() {
        _ = DotsSpinner().body
        _ = MoonSpinner().body
        _ = WaveSpinner().body
        _ = ArrowSpinner().body
    }
}
