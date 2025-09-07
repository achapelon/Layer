//
//  LayerDocument.swift
//  Layer
//
//  Created by Anthony Chapelon on 14/06/2025.
//

import SwiftUI
import UniformTypeIdentifiers

extension UTType {
    static var layerType: UTType {
        UTType(importedAs: "com.example.layer")
    }
}

struct LayerDocument: FileDocument {
    static var readableContentTypes: [UTType] { [.layerType] }

    var lines: [[CGPoint]] = []
    
    init() {}
    
    init(configuration: ReadConfiguration) throws {
        if let data = configuration.file.regularFileContents,
           let decoded = try? JSONDecoder().decode([[CGPoint]].self, from: data) {
            lines = decoded
        }
    }
    
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        let data = try JSONEncoder().encode(lines)
        return .init(regularFileWithContents: data)
    }
}
