//
//  DrawingView.swift
//  Layer
//
//  Created by Anthony Chapelon on 14/06/2025.
//

import SwiftUI

@MainActor
struct LayerView: View {
    @Binding var document: LayerDocument
    @Binding var showToolPanel: Bool
    @EnvironmentObject var toolManager: ToolManager
    
    var body: some View {
        ZStack {
            LayerCanvas(document: $document)
            
            if showToolPanel {
                ToolManagerPanel(toolManager: toolManager, onClose: { showToolPanel = false })
            }
        }
    }
    
}

