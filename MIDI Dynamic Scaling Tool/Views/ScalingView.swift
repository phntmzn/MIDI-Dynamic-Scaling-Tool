import SwiftUI

struct ScalingView: View {

    @State private var notes: [UInt8] = []
    @State private var scaledNotes: [UInt8] = []
    @State private var scaleFactor: Double = 1.0

    private let midiManager = MIDIManager()
    private let scaler = DynamicScale()

    var body: some View {
        VStack(spacing: 20) {
            Text("MIDI Dynamic Scaler")
                .font(.largeTitle)
                .bold()
                .padding()

            VStack(spacing: 8) {
                Text("Original Notes: \(notes.map { String($0) }.joined(separator: ", "))")
                Text("Scaled Notes: \(scaledNotes.map { String($0) }.joined(separator: ", "))")
            }

            HStack {
                Text("Scale Factor: \(String(format: "%.2f", scaleFactor))")
                Slider(value: $scaleFactor, in: 0.1...2.0, step: 0.01)
                    .padding()
            }

            Button("Apply Scaling") {
                scaledNotes = scaler.scale(values: notes, factor: scaleFactor)
            }
            .padding()
            .background(Color.green)
            .foregroundColor(.white)
            .cornerRadius(8)

            Spacer()
        }
        .padding()
        .onAppear {
            midiManager.onNoteReceived = { note, _, _ in
                DispatchQueue.main.async {
                    notes.append(note)
                }
            }
        }
    }
}

struct ScalingView_Previews: PreviewProvider {
    static var previews: some View {
        ScalingView()
    }
}
