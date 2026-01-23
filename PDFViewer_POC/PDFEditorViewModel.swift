//
//  PDFEditorViewModel.swift
//  PDFViewer_POC
//
//  Created by Nayan Dave on 21/01/26.
//

import Foundation
import PDFKit
import SwiftUI

final class PDFEditorViewModel: ObservableObject {
    @Published var pdfDocument: PDFDocument?
    @Published var currentTool: AnnotationTool? = nil
    @Published var selectedColor: Color = .blue
    
    @Published var pencilWidth: CGFloat = 4
    @Published var markerWidth: CGFloat = 12
    @Published var highlighterWidth: CGFloat = 30
    @Published var eraserWidth: CGFloat = 40

    var undoManager: UndoManager?
    private var currentAnnotation: PDFAnnotation?
    private var currentPath = UIBezierPath()
    private var originalPDFURL: URL?

    func toggleTool(_ tool: AnnotationTool) {
        currentTool = (currentTool == tool) ? nil : tool
    }

    var currentStrokeWidth: CGFloat {
        switch currentTool {
        case .pencil: return pencilWidth
        case .marker: return markerWidth
        case .highlighter: return highlighterWidth
        case .eraser: return eraserWidth
        default: return 2.0
        }
    }

    func setStrokeWidth(_ width: CGFloat) {
        switch currentTool {
        case .pencil: pencilWidth = width
        case .marker: markerWidth = width
        case .highlighter: highlighterWidth = width
        case .eraser: eraserWidth = width
        default: break
        }
    }

    func loadLocalPDF(url: URL) {
        pdfDocument = PDFDocument(url: url)
        originalPDFURL = url
    }
    
    var originalFileName: String? {
        guard let url = originalPDFURL else { return nil }
        return url.lastPathComponent
    }

    func eraseAnnotation(at point: CGPoint, on page: PDFPage) {
        let hitRect = CGRect(x: point.x - eraserWidth/2, y: point.y - eraserWidth/2, width: eraserWidth, height: eraserWidth)
        for annotation in page.annotations {
            if annotation.type == "Ink" && annotation.bounds.intersects(hitRect) {
                undoManager?.registerUndo(withTarget: self) { target in
                    page.addAnnotation(annotation)
                }
                page.removeAnnotation(annotation)
                break
            }
        }
    }

    func startAnnotation(on page: PDFPage, at point: CGPoint) {
        guard let tool = currentTool, tool != .eraser else { return }

        currentPath = UIBezierPath()
        currentPath.move(to: point)

        let annotation = PDFAnnotation(
            bounds: page.bounds(for: .mediaBox),
            forType: .ink,
            withProperties: nil
        )

        annotation.color = UIColor(selectedColor).withAlphaComponent(tool.defaultOpacity)
        let border = PDFBorder()
        border.lineWidth = currentStrokeWidth
        annotation.border = border

        undoManager?.registerUndo(withTarget: self) { target in
            page.removeAnnotation(annotation)
        }

        page.addAnnotation(annotation)
        currentAnnotation = annotation
        annotation.add(currentPath)
    }

    func addPoint(_ point: CGPoint) {
        guard let annotation = currentAnnotation else { return }
        annotation.remove(currentPath)
        currentPath.addLine(to: point)
        annotation.add(currentPath)
    }

    func finishAnnotation() {
        // Fix: Do not shrink bounds here as it causes coordinate shifts and disappears the mark
        currentAnnotation = nil
        currentPath = UIBezierPath()
    }

    func exportPDFData() -> Data? {
        pdfDocument?.dataRepresentation()
    }
}
