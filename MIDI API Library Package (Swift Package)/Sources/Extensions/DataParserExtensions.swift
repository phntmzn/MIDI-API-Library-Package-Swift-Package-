

import Foundation

public extension Array where Element == UInt8 {
    /// Converts an array of MIDI bytes to a hexadecimal string representation
    func hexString() -> String {
        return self.map { String(format: "%02X", $0) }.joined(separator: " ")
    }

    /// Converts an array of MIDI bytes to a binary string representation
    func binaryString() -> String {
        return self.map { String($0, radix: 2).leftPadded(to: 8) }.joined(separator: " ")
    }
}

public extension String {
    /// Left pads the string to a specified length with zeros
    func leftPadded(to length: Int) -> String {
        let padCount = max(0, length - self.count)
        return String(repeating: "0", count: padCount) + self
    }
}

// Example usage
let midiBytes: [UInt8] = [0x90, 0x3C, 0x64]
print(midiBytes.hexString())    // "90 3C 64"
print(midiBytes.binaryString()) // "10010000 00111100 01100100"