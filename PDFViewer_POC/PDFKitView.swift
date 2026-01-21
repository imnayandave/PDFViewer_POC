//
//  PDFKitView.swift
//  PDFViewer_POC
//

import SwiftUI
import PDFKit

struct PDFKitView: UIViewRepresentable {
    @ObservedObject var viewModel: PDFEditorViewModel
    let pdfDocument: PDFDocument
    @Environment(\.undoManager) var systemUndoManager

    func makeUIView(context: Context) -> PDFView {
        let pdfView = PDFView()
        pdfView.document = pdfDocument
        pdfView.autoScales = true

        DispatchQueue.main.async {
            viewModel.undoManager = systemUndoManager
        }

        let pan = UIPanGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.handlePan(_:)))
        pdfView.addGestureRecognizer(pan)

        context.coordinator.pdfView = pdfView
        return pdfView
    }

    func updateUIView(_ uiView: PDFView, context: Context) {
        let isDrawing = viewModel.currentTool != nil
        if let scrollView = uiView.subviews.first(where: { $0 is UIScrollView }) as? UIScrollView {
            scrollView.isScrollEnabled = !isDrawing
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(viewModel: viewModel)
    }

    final class Coordinator: NSObject {
        let viewModel: PDFEditorViewModel
        weak var pdfView: PDFView?

        init(viewModel: PDFEditorViewModel) {
            self.viewModel = viewModel
        }

        @objc func handlePan(_ g: UIPanGestureRecognizer) {
            guard let pdfView = pdfView, let tool = viewModel.currentTool else { return }
            let viewPoint = g.location(in: pdfView)
            guard let page = pdfView.page(for: viewPoint, nearest: true) else { return }
            let pagePoint = pdfView.convert(viewPoint, to: page)

            if tool == .eraser {
                if g.state == .began || g.state == .changed {
                    viewModel.eraseAnnotation(at: pagePoint, on: page)
                }
            } else {
                switch g.state {
                case .began: viewModel.startAnnotation(on: page, at: pagePoint)
                case .changed: viewModel.addPoint(pagePoint)
                case .ended, .cancelled: viewModel.finishAnnotation()
                default: break
                }
            }
        }
    }
}
