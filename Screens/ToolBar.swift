import SwiftUI

struct ToolbarView: View {
    var body: some View {
        HStack {
            Text("Dashboard")
                .font(.title2)
                .bold()
            Spacer()
            Button(action: {}) {
                Image(systemName: "square.and.arrow.down")
            }
            Button(action: {}) {
                Image(systemName: "arrow.clockwise")
            }
            Button(action: {}) {
                Image(systemName: "slider.horizontal.3")
            }
        }
        .padding()
        .background(Color(NSColor.controlBackgroundColor))
    }
}
