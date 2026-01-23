//
//  PDFSavePicker.swift
//  PDFViewer_POC
//
//  Created by Nayan Dave on 21/01/26.
//

import SwiftUI
import UIKit

struct PDFSavePicker: UIViewControllerRepresentable {
    let pdfData: Data
    let originalFileName: String?
    let onSaveComplete: (Bool) -> Void
    
    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let tempDir = FileManager.default.temporaryDirectory
        // Use original filename if available, otherwise create a default name
        let fileName = originalFileName ?? "Annotated_\(Int(Date().timeIntervalSince1970)).pdf"
        let tempURL = tempDir.appendingPathComponent(fileName)
        
        try? pdfData.write(to: tempURL)
        
        // Use export mode with the new unique URL
        let picker = UIDocumentPickerViewController(forExporting: [tempURL], asCopy: true)
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(onSaveComplete: onSaveComplete)
    }

    class Coordinator: NSObject, UIDocumentPickerDelegate {
        let onSaveComplete: (Bool) -> Void
        init(onSaveComplete: @escaping (Bool) -> Void) { self.onSaveComplete = onSaveComplete }
        
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            onSaveComplete(true)
        }
        
        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            onSaveComplete(false)
        }
    }
}
