//
//  LayerApp.swift
//  Layer
//
//  Created by Anthony Chapelon on 14/06/2025.
//

import SwiftUI

@main
struct LayerApp: App {
    @StateObject private var toolManager = ToolManager()
    @State private var showToolPanel: Bool = true
    
    var body: some Scene {
        DocumentGroup(newDocument: LayerDocument()) { file in
            LayerView(document: file.$document, showToolPanel: $showToolPanel)
                .environmentObject(toolManager)
                .ignoresSafeArea()
                .onAppear(perform: configureWindow)
        }
        .commands {
            WindowCommands(showToolPanel: $showToolPanel)
        }
    }
}

struct WindowCommands: Commands {
    @Binding var showToolPanel: Bool
    
    var body: some Commands {
        CommandGroup(before: .windowArrangement) {
            Button(showToolPanel ? "Hide Tools" : "Show Tools") {
                showToolPanel.toggle()
            }
            .keyboardShortcut("t", modifiers: [.command, .option])
        }
    }
}

private func configureWindow() {
    NSApplication.shared.windows.forEach { window in
        window.isOpaque = false
        window.backgroundColor = .clear
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        window.level = .floating
        window.styleMask.insert([.fullSizeContentView, .borderless])
        window.styleMask.remove([.titled, .closable, .miniaturizable, .resizable])
        
        if let screen = window.screen ?? NSScreen.main {
            window.setFrame(screen.visibleFrame, display: true)
        }
    }
}
