# MIDI Dynamic Scaling Tool

A Swift-based application that dynamically scales MIDI notes and velocities in real time. Ideal for composers, performers, and producers who want to adjust MIDI data on the fly.

---

## Features

- Record and visualize MIDI note input
- Apply dynamic scaling to notes and velocities
- Adjustable scaling factor with SwiftUI interface
- Modular architecture separating MIDI handling, scaling logic, and UI

---

## Project Structure

```
MIDIDynamicScaler/
├── MIDI/
│   └── MIDIManager.swift        # Handles MIDI input
├── Scaling/
│   └── DynamicScale.swift       # Performs scaling transformations
└── Views/
    └── ScalingView.swift        # SwiftUI view displaying notes and scaled results
```

---

## How It Works

1. **MIDIManager** listens for incoming MIDI notes.
2. **DynamicScale** applies scaling based on a user-defined factor.
3. **ScalingView** displays both original and scaled notes and allows interactive adjustments.

```
MIDI Input → DynamicScale → SwiftUI Visualization
```

---

## Example Usage

### Record a MIDI Note
```swift
let midiManager = MIDIManager()
midiManager.onNoteReceived = { note, velocity, channel in
    print("Received note: \(note), velocity: \(velocity), channel: \(channel)")
}
```

### Scale Notes
```swift
let scaler = DynamicScale()
let scaledNote = scaler.scale(value: 64, factor: 1.2)
print(scaledNote) // 77
```

### SwiftUI View
```swift
ScalingView() // Displays original and scaled notes with interactive slider
```

---

## Roadmap

- Real-time MIDI output of scaled notes
- Separate scaling for pitch and velocity
- Custom scaling curves
- Save and load scaling presets

---

## License

MIT License

Dynamically scale and visualize MIDI notes in real time using Swift and SwiftUI.
