

import Foundation
import CoreMIDI

/// MIDIManager
/// Handles incoming MIDI messages for the Dynamic Scaling Tool
final class MIDIManager {

    private var midiClient = MIDIClientRef()
    private var inputPort = MIDIPortRef()

    /// Callback triggered when a MIDI note is received (note, velocity, channel)
    var onNoteReceived: ((UInt8, UInt8, UInt8) -> Void)?

    init(clientName: String = "MIDIDynamicScalerClient") {
        MIDIClientCreate(clientName as CFString, nil, nil, &midiClient)
        MIDIInputPortCreate(midiClient, "InputPort" as CFString, midiReadCallback, Unmanaged.passUnretained(self).toOpaque(), &inputPort)

        // Connect to all available MIDI sources
        for i in 0..<MIDIGetNumberOfSources() {
            MIDIPortConnectSource(inputPort, MIDIGetSource(i), nil)
        }
    }

    private let midiReadCallback: MIDIReadProc = { packetList, refCon, _ in
        guard let refCon else { return }
        let manager = Unmanaged<MIDIManager>.fromOpaque(refCon).takeUnretainedValue()
        var packet = packetList.pointee.packet

        for _ in 0..<packetList.pointee.numPackets {
            let note = packet.data.1
            let velocity = packet.data.2
            let channel = packet.data.0 & 0x0F

            manager.onNoteReceived?(note, velocity, channel)

            packet = MIDIPacketNext(&packet).pointee
        }
    }
}

// Example usage
let midiManager = MIDIManager()
midiManager.onNoteReceived = { note, velocity, channel in
    print("Received note: \(note), velocity: \(velocity), channel: \(channel)")
}