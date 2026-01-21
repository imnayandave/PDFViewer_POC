//
//  EditorToolbarView.swift
//  PDFViewer_POC
//
//  Created by Nayan Dave on 21/01/26.
//

import SwiftUI

struct EditorToolbarView: View {
    @ObservedObject var viewModel: PDFEditorViewModel
    let onSave: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            HStack {
                ForEach(AnnotationTool.allCases) { tool in
                    let isSelected = viewModel.currentTool == tool
                    
                    Button(action: { viewModel.toggleTool(tool) }) {
                        Image(systemName: tool.iconName)
                            .padding(8)
                            .background(isSelected ? Color.blue : Color.gray.opacity(0.2))
                            .foregroundColor(isSelected ? .white : .primary)
                            .cornerRadius(8)
                    }
                }
            }

            HStack {
                ColorPicker("Color", selection: $viewModel.selectedColor)
                    .labelsHidden()

                if let tool = viewModel.currentTool {
                    Slider(value: Binding(
                        get: { viewModel.currentStrokeWidth },
                        set: { viewModel.setStrokeWidth($0) }
                    ), in: tool.minWidth...tool.maxWidth)
                }

                Button("Save", action: onSave)
                    .buttonStyle(.bordered)
            }
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
    }
}
