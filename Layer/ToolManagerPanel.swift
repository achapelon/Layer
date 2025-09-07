//
//  ToolManagerView.swift
//  Layer
//
//  Created by Anthony Chapelon on 20/07/2025.
//

import SwiftUI

class ToolManager: ObservableObject {
    enum ToolType: String, CaseIterable {
        case pencil = "Pencil"
        case eraser = "Eraser"
    }
    
    @Published var currentTool: ToolType = .pencil
    @Published var size: CGFloat = 28
    
    func circleCursor(diameter: CGFloat, color: NSColor = .white) -> NSCursor {
        let size = NSSize(width: diameter, height: diameter)
        let image = NSImage(size: size)
        image.lockFocus()
        let rect = NSRect(origin: .zero, size: size)
        color.withAlphaComponent(0.5).setFill()
        NSBezierPath(ovalIn: rect).fill()
        image.unlockFocus()
        
        return NSCursor(
            image: image,
            hotSpot: NSPoint(x: 14, y: 14)
        )
    }
}

struct ToolManagerPanel: View {
    @ObservedObject var toolManager: ToolManager
    @State private var position: CGPoint = CGPoint(x: 140, y: 160)
    @State private var isHovered = false

    var onClose: () -> Void         // <-- Callback fermeture
    
    var body: some View {
        VStack(spacing: 10) {
            // Ligne du haut du panel avec bouton fermeture à droite
            HStack {
                Button(action: onClose) {
                    Image(systemName: "xmark")
                        .foregroundColor(.primary)
                        .imageScale(.small)
                }
                .buttonStyle(PlainButtonStyle())
                .transition(.opacity)
                //.opacity(isHovered ? 1 : 0)
            }
            .padding(.top, -10)
            .padding(.leading, -10)
            .padding(.trailing, 120)
            
            HStack(spacing: 12) {
                Image(systemName: "eraser")
                    .imageScale(.large)
                
                Toggle(isOn: Binding(
                    get: { toolManager.currentTool == .pencil },
                    set: { toolManager.currentTool = $0 ? .pencil : .eraser }
                )) {}
                    .toggleStyle(SwitchToggleStyle(tint: .accentColor))
                
                Image(systemName: "pencil")
                    .imageScale(.large)
            }
            //.padding()
            
            if toolManager.currentTool == .eraser {
                VStack {
                    Text("Size of eraser (\(Int(toolManager.size)))")
                        .font(.caption2)
                        .opacity(0.7)
                    HStack {
                        Image(systemName: "circle.lefthalf.fill")
                            .foregroundColor(.secondary)
                        Slider(
                            value: $toolManager.size,
                            in: 15...60, // plage de taille réglable
                            step: 1
                        )
                        .frame(width: 100)
                        Image(systemName: "circle.righthalf.fill")
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(16)
        .shadow(radius: 14)
        //.frame(maxWidth: 120)
        .transition(.slide)
        .position(position)
        .gesture(
            DragGesture()
                .onChanged { value in
                    self.position = value.location
                }
        )
        /*.onHover { hovering in
         withAnimation(.easeInOut(duration: 0.15)) {
         isHovered = hovering
         }
         }*/
        

    }
}

#Preview {
    ToolManagerPanel(toolManager: ToolManager(), onClose: {})
}
