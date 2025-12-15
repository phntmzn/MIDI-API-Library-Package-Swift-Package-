

import XCTest
@testable import SwiftMIDIPackage

final class MIDIManagerTests: XCTestCase {

    func testHexStringExtension() {
        let bytes: [UInt8] = [0x90, 0x3C, 0x64]
        XCTAssertEqual(bytes.hexString(), "90 3C 64")
    }

    func testMIDIManagerInitialization() {
        let manager = MIDIManager()
        XCTAssertNotNil(manager)
    }

    func testMIDIEventCallback() {
        let manager = MIDIManager()
        let expectation = XCTestExpectation(description: "MIDI event received")

        manager.onMIDIEvent = { note, velocity, channel in
            XCTAssertEqual(note, 60)
            XCTAssertEqual(velocity, 100)
            XCTAssertEqual(channel, 1)
            expectation.fulfill()
        }

        // Simulate MIDI callback manually
        manager.onMIDIEvent?(60, 100, 1)

        wait(for: [expectation], timeout: 1.0)
    }
}