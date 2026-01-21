//
//  ContentView.swift
//  PDFViewer_POC
//
//  Created on 20/01/26.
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
            Group {
                if let doc = viewModel.pdfDocument {
                    VStack {
                        EditorToolbarView(viewModel: viewModel) {
                            pdfData = viewModel.exportPDFData()
                            showSaver = pdfData != nil
                        }
                        PDFKitView(viewModel: viewModel, pdfDocument: doc)
                    }
                } else {
                    Button("Load PDF") {
                        showImporter = true
                    }
                }
            }
            .navigationTitle("PDF Editor")
        }
        .fileImporter(
            isPresented: $showImporter,
            allowedContentTypes: [.pdf]
        ) { result in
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
