//
//  DrawingCanvas.swift
//  Layer
//
//  Created by Anthony Chapelon on 21/07/2025.
//

import SwiftUI

struct LayerCanvas: View {
    @Binding var document: LayerDocument
    @State var currentLine: [CGPoint] = []
    @EnvironmentObject var toolManager: ToolManager
    @State var toolLocation: CGPoint = .zero
    var color: Color = .black
    var width: CGFloat = 2
    
    var body: some View {
        // Dessine toutes les lignes terminées
        ForEach(document.lines, id: \.self) { line in
            Dots(points: line)
        }
        //Lines(lines: document.lines, color: color, width: width)

        // Dessine la ligne en cours de dessin
                    if !currentLine.isEmpty {
                        Dots(points: currentLine)
                    }
        
        Canvas { context, size in

            
            
        }
        //.contentShape(Rectangle())
        .gesture(
            DragGesture(minimumDistance: 0)
                .onChanged { value in
                    toolLocation = value.location
                    currentLine.append(toolLocation)
                    
                    if toolManager.currentTool == .eraser {
                        eraseLinesUnder(currentLine)
                        currentLine = []
                    } else {
                        if let lastPoint = document.lines.last?.last,
                           let currentPoint = currentLine.last {
                            pointsBetween(start: lastPoint, end: currentPoint)
                                .dropFirst() // pour ne pas dupliquer lastPoint
                                .forEach { currentLine.append($0) }
                        }
                    }
                    
                }
                .onEnded { _ in
                    if toolManager.currentTool == .pencil {
                        document.lines.append(currentLine)
                    }
                    currentLine = []
                }
        )
        .ignoresSafeArea()
        .background(Color.gray.opacity(0.3))
        .onHover { hovering in
            if hovering {
                // Choix du curseur selon l’outil :
                switch toolManager.currentTool {
                case .pencil:
                    NSCursor.crosshair.push() // ou .pencil si vous avez un custom
                case .eraser:
                    toolManager.circleCursor(diameter: toolManager.size).push()
                }
            } else {
                // Restaure le curseur normal en sortant
                NSCursor.pop()
            }
        }
    }
    
    private func eraseLinesUnder(_ eraserPath: [CGPoint]) {
        let threshold: CGFloat = toolManager.size / 2
        for (i, line) in document.lines.enumerated() {
            document.lines[i] = line.filter { point in
                // Garder le point si aucun point du chemin de gomme n’est trop proche
                !eraserPath.contains(where: { distance(point, $0) <= threshold })
            }
        }
        document.lines.removeAll { $0.isEmpty }
    }
    
    private func distance(_ a: CGPoint, _ b: CGPoint) -> CGFloat {
        hypot(a.x - b.x, a.y - b.y)
    }
    
    private func pointsBetween(start: CGPoint, end: CGPoint) -> [CGPoint] {
        let dx = end.x - start.x
        let dy = end.y - start.y
        let distance = hypot(dx, dy)
        guard distance > 0 else { return [start] }
        let steps = Int(distance)
        return (0...steps).map { i in
            let t = CGFloat(i) / CGFloat(steps)
            return CGPoint(x: start.x + dx * t, y: start.y + dy * t)
        }
    }

}
