

import Foundation

/// DynamicScale
/// Provides functionality to scale MIDI note values and velocities dynamically
final class DynamicScale {

    /// Scale a single MIDI value (0-127) by a factor, clamped to 0-127
    func scale(value: UInt8, factor: Double) -> UInt8 {
        let scaled = Double(value) * factor
        return UInt8(max(0, min(127, Int(round(scaled)))))
    }

    /// Scale an array of MIDI values
    func scale(values: [UInt8], factor: Double) -> [UInt8] {
        return values.map { scale(value: $0, factor: factor) }
    }
}

// Example usage
let scaler = DynamicScale()
let originalValues: [UInt8] = [40, 64, 100]
let scaledValues = scaler.scale(values: originalValues, factor: 1.2)
print("Original: \(originalValues), Scaled: \(scaledValues)")