import SwiftUI
import AppKit
import ObjectiveC

// MARK: - Associated-object key (avoid running config multiple times)
private var windowConfiguredKey: UInt8 = 0

extension NSWindow {
    var isConfiguredResizable: Bool {
        get { (objc_getAssociatedObject(self, &windowConfiguredKey) as? Bool) ?? false }
        set { objc_setAssociatedObject(self, &windowConfiguredKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC) }
    }
}

struct ContentView: View {
    @State private var prompt: String = ""
     @State private var referenceImage: NSImage? = nil
     @State private var quality: String = "Standard"
     @State private var speed: String = "Normal"
     @State private var aspectRatio: String = "1:1"
    var body: some View {
        HStack(spacing: 0) {
            SidebarView(
                      prompt: $prompt,
                      referenceImage: $referenceImage,
                      quality: $quality,
                      speed: $speed,
                      aspectRatio: $aspectRatio
                  )   // ⬅️ from SidebarView.swift
                .frame(minWidth: 250, idealWidth: 280)

            Divider()

            MainContentView()  // ⬅️ from MainContentView.swift
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .background(WindowAccessor { window in
            configure(window: window)
        })
    }
}

// ✅ Preview for Xcode
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .frame(width: 1200, height: 800)
    }
}

// MARK: - Configure window once
private func configure(window: NSWindow?) {
    guard let window = window, !window.isConfiguredResizable else { return }
    window.isConfiguredResizable = true
    
    // allow resize
    window.styleMask.insert(.resizable)
    
    // set default window size
    let initial = NSSize(width: 1200, height: 800)
    window.setContentSize(initial)
    window.center()
    
    // allow shrink + grow
    window.minSize = NSSize(width: 600, height: 400)
    window.maxSize = NSSize(width: 3000, height: 2000)
}

// MARK: - Helper to grab NSWindow
struct WindowAccessor: NSViewRepresentable {
    var onWindowAvailable: (NSWindow?) -> Void
    
    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        DispatchQueue.main.async {
            self.onWindowAvailable(view.window)
        }
        return view
    }
    
    func updateNSView(_ nsView: NSView, context: Context) {
        DispatchQueue.main.async {
            self.onWindowAvailable(nsView.window)
        }
    }
}
