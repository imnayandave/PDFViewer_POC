//
//  ContentView.swift
//  PDFViewer_POC
//

import SwiftUI
import PDFKit
import UniformTypeIdentifiers

struct PDFSaveItem: Identifiable {
    let id = UUID()
    let data: Data
    let originalFileName: String?
}

struct ContentView: View {
    @ObservedObject var viewModel: PDFEditorViewModel
    @State private var saveItem: PDFSaveItem?
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {
            // Inside your save action in ContentView
            EditorToolbarView(viewModel: viewModel) {
                if let data = viewModel.exportPDFData() {
                    // Set the save item directly - this ensures data is available when sheet shows
                    self.saveItem = PDFSaveItem(data: data, originalFileName: viewModel.originalFileName)
                }
            }
            PDFKitView(viewModel: viewModel, pdfDocument: viewModel.pdfDocument!)
        }
//        .navigationBarTitle("PDF Viewer", displayMode: .inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("PDF Editor")
                            .foregroundColor(.blue)
                    }
                }
            }
        }
        .sheet(item: $saveItem) { item in
            PDFSavePicker(pdfData: item.data, originalFileName: item.originalFileName) { _ in }
        }
    }
}
