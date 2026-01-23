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
                Button(action: { viewModel.undoManager?.undo() }) {
                    Image(systemName: "arrow.uturn.backward")
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .foregroundColor(.primary)
                        .cornerRadius(8)
                }
                .disabled(!(viewModel.undoManager?.canUndo ?? false))
                
                ForEach(AnnotationTool.allCases) { tool in
                    Button(action: { viewModel.toggleTool(tool) }) {
                        Image(systemName: tool.iconName)
                            .padding(8)
                            .background(viewModel.currentTool == tool ? Color.blue : Color.gray.opacity(0.2))
                            .foregroundColor(viewModel.currentTool == tool ? .white : .primary)
                            .cornerRadius(8)
                    }
                }
                
                Button(action: { viewModel.undoManager?.redo() }) {
                    Image(systemName: "arrow.uturn.forward")
                        .padding(8)
                        .background(Color.gray.opacity(0.2))
                        .foregroundColor(.primary)
                        .cornerRadius(8)
                }
                .disabled(!(viewModel.undoManager?.canRedo ?? false))
            }

            HStack {
                ColorPicker("Color", selection: $viewModel.selectedColor)
                    .labelsHidden()

                if let tool = viewModel.currentTool {
                    Slider(value: Binding(
                        get: { viewModel.currentStrokeWidth },
                        set: { viewModel.setStrokeWidth($0) }
                    ), in: tool.minWidth...tool.maxWidth)
                } else {
                    Spacer()
                }

                Button("Save", action: onSave)
                    .buttonStyle(.bordered)
            }
            .frame(maxWidth: .infinity)
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .frame(maxWidth: .infinity)
        .background {
            Rectangle()
                .fill(Color(UIColor.secondarySystemBackground))
                .ignoresSafeArea(edges: .horizontal)
        }
    }
}
