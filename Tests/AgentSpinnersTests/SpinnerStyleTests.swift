import XCTest
@testable import AgentSpinners

final class SpinnerStyleTests: XCTestCase {

    func testAllCasesCount() {
        XCTAssertEqual(SpinnerStyle.allCases.count, 55,
            "Expected 55 spinners total (32 braille + 15 ASCII + 2 arrows + 6 emoji)")
    }

    func testCategoryDistribution() {
        let counts = Dictionary(grouping: SpinnerStyle.allCases, by: \.category)
            .mapValues(\.count)
        XCTAssertEqual(counts[.braille], 32, "Braille count")
        XCTAssertEqual(counts[.ascii], 15, "ASCII count")
        XCTAssertEqual(counts[.arrows], 2, "Arrows count")
        XCTAssertEqual(counts[.emoji], 6, "Emoji count")
    }

    func testEveryStyleHasNonEmptyFrames() {
        for style in SpinnerStyle.allCases {
            let entry = SpinnerRegistry.frames(for: style)
            XCTAssertFalse(entry.frames.isEmpty,
                "\(style) has no frames — registry bug")
            for (i, frame) in entry.frames.enumerated() {
                XCTAssertFalse(frame.isEmpty,
                    "\(style) frame[\(i)] is the empty string")
            }
        }
    }

    func testEveryStyleHasReasonableInterval() {
        for style in SpinnerStyle.allCases {
            let entry = SpinnerRegistry.frames(for: style)
            XCTAssertGreaterThan(entry.interval, 0,
                "\(style) has non-positive interval")
            XCTAssertLessThan(entry.interval, 1.0,
                "\(style) interval > 1s — likely a unit conversion bug (ms → s missing)")
        }
    }

    func testFramesAreUTF8RoundTrippable() {
        for style in SpinnerStyle.allCases {
            for frame in SpinnerRegistry.frames(for: style).frames {
                guard let data = frame.data(using: .utf8),
                      let decoded = String(data: data, encoding: .utf8)
                else {
                    XCTFail("\(style) frame failed UTF-8 round-trip")
                    return
                }
                XCTAssertEqual(decoded, frame, "\(style) frame mutated through UTF-8")
            }
        }
    }

    func testRawValuesAreUnique() {
        let raws = SpinnerStyle.allCases.map(\.rawValue)
        XCTAssertEqual(Set(raws).count, raws.count,
            "Duplicate rawValue in SpinnerStyle — registry/enum drift")
    }

    func testKnownFrameCounts() {
        XCTAssertEqual(SpinnerRegistry.frames(for: .dots).frames.count, 10)
        XCTAssertEqual(SpinnerRegistry.frames(for: .moon).frames.count, 8)
        XCTAssertEqual(SpinnerRegistry.frames(for: .wave).frames.count, 8)
        XCTAssertEqual(SpinnerRegistry.frames(for: .scan).frames.count, 10)
        XCTAssertEqual(SpinnerRegistry.frames(for: .dots12).frames.count, 56)
        XCTAssertEqual(SpinnerRegistry.frames(for: .arrow).frames.count, 8)
        XCTAssertEqual(SpinnerRegistry.frames(for: .doubleArrow).frames.count, 8)
    }

    func testKnownIntervals() {
        XCTAssertEqual(SpinnerRegistry.frames(for: .dots).interval, 0.080, accuracy: 1e-9)
        XCTAssertEqual(SpinnerRegistry.frames(for: .scan).interval, 0.070, accuracy: 1e-9)
        XCTAssertEqual(SpinnerRegistry.frames(for: .wave).interval, 0.100, accuracy: 1e-9)
        XCTAssertEqual(SpinnerRegistry.frames(for: .bounce).interval, 0.120, accuracy: 1e-9)
    }
}
