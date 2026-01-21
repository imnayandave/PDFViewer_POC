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
    
    @Published var pencilWidth: CGFloat = 2
    @Published var markerWidth: CGFloat = 6
    @Published var highlighterWidth: CGFloat = 12
    @Published var eraserWidth: CGFloat = 10

    // Access to the system UndoManager
    var undoManager: UndoManager?

    private var currentAnnotation: PDFAnnotation?
    private var currentPath = UIBezierPath()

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
    }

    // MARK: - Drawing Logic
    
    func startAnnotation(on page: PDFPage, at point: CGPoint) {
        guard let tool = currentTool, tool != .eraser else { return }

        // 1. Initialize a new path
        currentPath = UIBezierPath()
        currentPath.move(to: point)

        // 2. Create the annotation.
        // Use the full page bounds to avoid clipping issues during live drawing.
        let annotation = PDFAnnotation(
            bounds: page.bounds(for: .mediaBox),
            forType: .ink,
            withProperties: nil
        )

        annotation.color = UIColor(selectedColor).withAlphaComponent(tool.defaultOpacity)
        let border = PDFBorder()
        border.lineWidth = currentStrokeWidth
        annotation.border = border

        // 3. Add the initial path segment
        annotation.add(currentPath)

        // 4. Register Undo Action
        undoManager?.registerUndo(withTarget: self) { target in
            page.removeAnnotation(annotation)
        }

        // 5. Add to page
        page.addAnnotation(annotation)
        currentAnnotation = annotation
    }

    func addPoint(_ point: CGPoint) {
        guard let annotation = currentAnnotation else { return }
        
        // FIX: To update a drawing in real-time without crashing,
        // we remove the old path version and add the updated one.
        annotation.remove(currentPath)
        currentPath.addLine(to: point)
        annotation.add(currentPath)
    }

    func finishAnnotation() {
        // Once drawing is finished, we keep the page-level bounds
        // to ensure the mark doesn't "jump" or disappear.
        currentAnnotation = nil
        currentPath = UIBezierPath()
    }

    func exportPDFData() -> Data? {
        pdfDocument?.dataRepresentation()
    }
}
