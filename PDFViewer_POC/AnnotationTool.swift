//
//  AnnotationTool.swift
//  PDFViewer_POC
//
//  Created by Nayan Dave on 21/01/26.
//

import Foundation
import SwiftUI

enum AnnotationTool: String, CaseIterable, Identifiable {
    case pencil, marker, highlighter, eraser
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .pencil: return "Pencil"
        case .marker: return "Marker"
        case .highlighter: return "Highlighter"
        case .eraser: return "Eraser"
        }
    }
    
    // Missing property that caused compiler timeout
    var iconName: String {
        switch self {
        case .pencil: return "pencil"
        case .marker: return "pencil.tip"
        case .highlighter: return "highlighter"
        case .eraser: return "eraser"
        }
    }
    
    var defaultOpacity: CGFloat {
        switch self {
        case .pencil: return 1.0
        case .marker: return 0.7
        case .highlighter: return 0.3
        case .eraser: return 1.0
        }
    }
    
    var minWidth: CGFloat {
        switch self {
        case .pencil: return 1.0
        case .marker: return 4.0
        case .highlighter: return 8.0
        case .eraser: return 5.0
        }
    }
    
    var maxWidth: CGFloat {
        switch self {
        case .pencil: return 5.0
        case .marker: return 10.0
        case .highlighter: return 20.0
        case .eraser: return 15.0
        }
    }
}
