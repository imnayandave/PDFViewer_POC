//
//  ContentView.swift
//  PDFViewer_POC
//

import SwiftUI
import PDFKit
import UniformTypeIdentifiers

struct ContentView: View {
    @StateObject private var viewModel = PDFEditorViewModel()
    @State private var showImporter = false
    @State private var showSaver = false
    @State private var pdfData: Data?

    var body: some View {
        NavigationView {
            VStack {
                if let doc = viewModel.pdfDocument {
                    // FIX: viewModel.undoManager (Direct), NOT $viewModel.undoManager (Binding)
                    HStack {
                        Button(action: { viewModel.undoManager?.undo() }) {
                            Image(systemName: "arrow.uturn.backward")
                            Text("Undo")
                        }
                        .disabled(!(viewModel.undoManager?.canUndo ?? false))
                        
                        Spacer()
                        
                        Button(action: { viewModel.undoManager?.redo() }) {
                            Text("Redo")
                            Image(systemName: "arrow.uturn.forward")
                        }
                        .disabled(!(viewModel.undoManager?.canRedo ?? false))
                    }
                    .padding(.horizontal)

                    EditorToolbarView(viewModel: viewModel) {
                        pdfData = viewModel.exportPDFData()
                        showSaver = pdfData != nil
                    }
                    
                    PDFKitView(viewModel: viewModel, pdfDocument: doc)
                } else {
                    Button("Open PDF from Files") {
                        showImporter = true
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
            .navigationTitle("PDF Markup")
        }
        .fileImporter(isPresented: $showImporter, allowedContentTypes: [.pdf]) { result in
            if case let .success(url) = result {
                viewModel.loadLocalPDF(url: url)
            }
        }
        .sheet(isPresented: $showSaver) {
            if let data = pdfData {
                PDFSavePicker(pdfData: data) { _ in }
            }
        }
    }
}
