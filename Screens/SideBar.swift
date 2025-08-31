import SwiftUI

struct SidebarView: View {
    @Binding var prompt: String
    @Binding var referenceImage: NSImage?
    @Binding var quality: String
    @Binding var speed: String
    @Binding var aspectRatio: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Credits
            HStack {
                Text("Credits: 120").bold()
                Spacer()
            }
            .padding(.bottom, 10)

            // Prompt
            VStack(alignment: .leading) {
                Text("Prompt")
                TextEditor(text: $prompt)
                    .frame(height: 100)
                    .border(Color.gray.opacity(0.3))
            }

            // Reference Image
            VStack(alignment: .leading) {
                Text("Reference Image")
                Rectangle()
                    .strokeBorder(Color.gray.opacity(0.4), style: StrokeStyle(lineWidth: 1, dash: [4]))
                    .frame(height: 120)
                    .overlay(Text("Drop or Select Image").foregroundColor(.gray))
            }

            // Quality
            Picker("Quality", selection: $quality) {
                Text("Standard").tag("Standard")
                Text("HD").tag("HD")
            }.pickerStyle(SegmentedPickerStyle())

            // Speed
            Picker("Speed", selection: $speed) {
                Text("Normal").tag("Normal")
                Text("Fast").tag("Fast")
            }.pickerStyle(SegmentedPickerStyle())

            // Aspect Ratio
            Picker("Aspect Ratio", selection: $aspectRatio) {
                Text("1:1").tag("1:1")
                Text("16:9").tag("16:9")
                Text("4:3").tag("4:3")
            }.pickerStyle(SegmentedPickerStyle())

            // Generate Button
            Button(action: {}) {
                Text("Generate")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .padding(.top, 10)

            Spacer()

            // Pro Tips
            VStack(alignment: .leading, spacing: 6) {
                Text("Pro Tips").font(.headline)
                Text("• Use detailed prompts.")
                Text("• Try different aspect ratios.")
                Text("• Reference images improve results.")
            }
            .font(.caption)
            .foregroundColor(.gray)
        }
        .padding()
        .frame(minWidth: 260, maxWidth: 300)
        .background(Color(NSColor.windowBackgroundColor))
    }
}
