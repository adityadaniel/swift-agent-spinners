import XCTest
import SwiftUI
@testable import AgentSpinners

final class SpinnerViewTests: XCTestCase {

    func testSpinnerInstantiatesForEveryStyle() {
        for style in SpinnerStyle.allCases {
            let s = Spinner(style: style)
            _ = s.body
        }
    }

    func testSpinnerCustomSizeAndColor() {
        let s = Spinner(style: .dots, size: 48, color: .red)
        XCTAssertEqual(s.size, 48)
        _ = s.color
        XCTAssertEqual(s.style, .dots)
    }

    func testSpinnerDefaultArgs() {
        let s = Spinner(style: .moon)
        XCTAssertEqual(s.size, 24)
        _ = s.color
    }
}
