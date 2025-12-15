# MIDI API Library Package (Swift Package)

A Swift Package providing a simple and flexible API for working with MIDI devices, messages, and events in Swift applications.

---

## Features

- Core MIDI handling with `MIDIManager`
- MIDI message parsing and event callbacks
- Swift extensions for convenient MIDI data manipulation
- Fully tested and ready for integration into Swift projects

---

## Installation

Add the package to your Swift project using Swift Package Manager:

```
dependencies: [
    .package(url: "https://github.com/yourusername/MIDI-API-Library-Package.git", from: "1.0.0")
]
```

Then add `MIDIAPI` as a dependency to your target.

---

## Usage

```swift
import MIDIAPI

let midiManager = MIDIManager()
midiManager.onMIDIEvent = { note, velocity, channel in
    print("Note: \(note), Velocity: \(velocity), Channel: \(channel)")
}
```

### Extensions
```swift
let bytes: [UInt8] = [0x90, 0x3C, 0x64]
print(bytes.hexString()) // Outputs: "90 3C 64"
```

---

## License

MIT License

Use this package freely in your Swift projects.
