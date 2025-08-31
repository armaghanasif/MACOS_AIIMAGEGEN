import SwiftUI

struct MainContentView: View {
    var body: some View {
        VStack(spacing: 0) {
            ToolbarView()
            Spacer()
            Rectangle()
                .fill(Color.gray.opacity(0.1))
                .overlay(Text("Generated Image Appears Here").foregroundColor(.gray))
            Spacer()
        }
    }
}
