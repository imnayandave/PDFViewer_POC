# PDF Viewer POC - New Implementation

## Overview
This is a complete revamp of the PDF annotation app using native PDFKit with PDFAnnotation (ink annotations) instead of PencilKit.

## Architecture

### MVVM Structure
- **PDFViewModel**: Manages PDF loading, saving, and document state
- **PDFAnnotationManager**: Handles annotations, undo/redo, and drawing state
- **PDFKitView**: UIViewRepresentable wrapper for PDFView with gesture handling
- **ToolbarView**: SwiftUI toolbar with tool selection and controls
- **PDFEditorView**: Main SwiftUI view that orchestrates everything

## Key Features

1. **PDF Annotation Tools**:
   - ✏️ Pencil (freehand drawing)
   - 🖊 Marker
   - 🖍 Highlighter (with transparency)
   - 🧽 Eraser

2. **Undo/Redo**: Full undo/redo support using UndoManager

3. **PDF Loading**: Supports both local files and remote URLs

4. **PDF Saving**: Saves PDFs with annotations permanently embedded

## Implementation Details

### Annotation Creation
- Uses `PDFAnnotation` with type `.ink`
- Stores ink paths as `NSArray` of `NSArray` of `NSValue` (CGPoint)
- Updates annotation bounds dynamically as user draws

### Gesture Handling
- `UIPanGestureRecognizer` for drawing (pencil, marker, highlighter)
- `UITapGestureRecognizer` for eraser
- Converts touch points to PDF page coordinates

### Undo/Redo
- Each annotation addition/removal is registered with UndoManager
- Proper undo/redo registration for both add and erase operations

## Files Created

1. `AnnotationTool.swift` - Tool enum with properties
2. `PDFAnnotationManager.swift` - Annotation management and undo/redo
3. `PDFKitView.swift` - PDFView wrapper with gestures
4. `PDFViewModel.swift` - PDF document management
5. `ToolbarView.swift` - Tool selection UI
6. `PDFEditorView.swift` - Main editor view

## Note on Old Files

The old `OnlinePDFEditorView.swift` and `OfflinePDFEditorView.swift` files are still in the project but are not used by the new implementation. They should be removed from the Xcode project to avoid build errors, or the project should be cleaned up to only include the new files.

## Testing

To test the app:
1. Run the app
2. Load a PDF (from Files or URL)
3. Select a tool and draw
4. Test undo/redo
5. Save the PDF and verify annotations are embedded
