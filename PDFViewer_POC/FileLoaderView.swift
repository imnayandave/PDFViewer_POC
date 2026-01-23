//
//  FileLoaderView.swift
//  PDFViewer_POC
//
//  Created by Nayan Dave on 22/01/26.
//

import SwiftUI

struct FileLoaderView: View {
    
    @State var showFileImporter: Bool = false
    @State var viewModel = PDFEditorViewModel()
    @State var shouldNavigate: Bool = false
    
    var body: some View {
        NavigationView {
            VStack {
                NavigationLink(destination: ContentView(viewModel: viewModel),
                               isActive: $shouldNavigate) {
                    EmptyView()
                }
                Button("Load PDF From Files") {
                    showFileImporter = true
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .fileImporter(isPresented: $showFileImporter, allowedContentTypes: [.pdf]) { result in
            if case let .success(url) = result {
                viewModel.loadLocalPDF(url: url)
                shouldNavigate = true
            }
        }
        .navigationViewStyle(.stack)
    }
}

#Preview {
    FileLoaderView()
}
