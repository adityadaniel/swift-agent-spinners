import XCTest
@testable import AgentSpinners

final class AgentSpinnersTests: XCTestCase {
    func testVersionDefined() {
        XCTAssertFalse(AgentSpinners.version.isEmpty)
    }
}
