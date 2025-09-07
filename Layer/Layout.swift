//
//  Layout.swift
//  Layer
//
//  Created by Anthony Chapelon on 30/07/2025.
//

import SwiftUI

struct Line: Shape {
    let points: [CGPoint]

    func path(in rect: CGRect) -> Path {
        Path { path in
            guard let first = points.first else { return }
            path.move(to: first)
            for pt in points.dropFirst() {
                path.addLine(to: pt)
            }
        }
    }
}

struct LineSegment: Shape {
    var from: CGPoint
    var to: CGPoint
    
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.move(to: from)
            path.addLine(to: to)
        }
    }
}

struct Lines: View {
    let lines: [[CGPoint]]
    var color: Color = .black
    var width: CGFloat = 2
    
    init(lines: [[CGPoint]]) {
        self.lines = lines
    }
    init(lines: [[CGPoint]], color: Color) {
        self.lines = lines
        self.color = color
    }
    init(lines: [[CGPoint]], width: CGFloat) {
        self.lines = lines
        self.width = width
    }
    init(lines: [[CGPoint]], color: Color = .black, width: CGFloat = 2) {
        self.lines = lines
        self.color = color
        self.width = width
    }
    var body: some View {
        GeometryReader { geometry in
            ForEach(lines, id: \.self) { line in
                Line(points: line)
                    .stroke(color, lineWidth: width)
            }
        }
    }
}

struct Dot: Shape {
    func path(in rect: CGRect) -> Path {
        Path { path in
            path.addEllipse(in: CGRect(x: rect.midX - 2, y: rect.midY - 2, width: 4, height: 4))
        }
    }
}

struct Dots: View {
    let points: [CGPoint]
    let color: Color = .black
    
    var body: some View {
        /*GeometryReader { geometry in
            ForEach(points, id: \.self) { point in
                Dot()
                    .fill(Color.black)
                    .position(point)
            }
        }*/
        Canvas { context, size in
            for pt in points {
                let r: CGFloat = 4
                let rect = CGRect(x: pt.x - r/2, y: pt.y - r/2, width: r, height: r)
                context.fill(Path(ellipseIn: rect), with: .color(color))
            }
        }
    }
}
