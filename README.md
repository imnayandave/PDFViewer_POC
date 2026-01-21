# PDF Viewer POC - SwiftUI PDF Annotation App

A comprehensive SwiftUI application demonstrating PDF viewing and annotation capabilities with two distinct scenarios: Online (real-time collaborative) and Offline (local editing).

## Features

### Core Annotation Tools
- ✏️ **Pen**: Precise drawing tool for detailed annotations
- 🖊️ **Marker**: Thicker strokes for emphasis
- 🖍️ **Highlighter**: Semi-transparent highlighting (30% opacity)
- 🧹 **Eraser**: Vector-based eraser for precise removal
- ↶ **Undo/Redo**: Full undo/redo support using PencilKit's built-in manager
- 🎨 **Color Picker**: Multiple color options for annotations
- 📏 **Width Adjustment**: Adjustable tool width (1-20 pixels)

### Two Scenarios

#### 1. Online PDF Editor (`OnlinePDFEditor/`)
- Load PDFs from URL
- Real-time collaborative annotation (simulated)
- Efficient sync of annotation data only (not entire PDF)
- Download annotated PDFs
- Optimized for large PDF files

#### 2. Offline PDF Editor (`OfflinePDFEditor/`)
- Load PDFs from device storage
- Complete offline functionality
- Local annotation processing
- Download/save annotated PDFs
- No internet connection required

## Architecture

### Solution for Large PDF Files (Online Scenario)

**Problem**: Large PDF files (100MB+) cannot be efficiently uploaded/downloaded repeatedly for real-time editing.

**Solution**: 
1. **Original PDF stays on server**: The PDF file is stored once on the server
2. **Only annotation data is synced**: Annotation data (PKDrawing) is typically < 100KB
3. **Server-side merging**: Server merges annotations with original PDF when needed
4. **Efficient updates**: Only changed annotation data is transmitted

**Data Flow**:
```
Client → Server: Annotation Data (~50KB)
Server → Clients: Broadcast annotation updates
Client → Server: Download request
Server → Client: Merged PDF (one-time)
```

### Technology Stack

- **SwiftUI**: Modern declarative UI framework
- **PDFKit**: Native PDF rendering and manipulation
- **PencilKit**: Native drawing and annotation framework
- **iOS 15.0+**: Minimum deployment target

## Project Structure

```
PDFViewer_POC/
├── PDFViewer_POC/
│   ├── Shared/
│   │   ├── AnnotationTool.swift          # Tool definitions
│   │   ├── PDFAnnotationView.swift       # PDF + Canvas view wrapper
│   │   └── PDFAnnotationManager.swift    # Annotation state management
│   ├── OnlinePDFEditor/
│   │   ├── OnlinePDFEditorView.swift     # Online editor UI
│   │   ├── AnnotationSyncManager.swift   # Real-time sync manager
│   │   └── MANUAL.md                     # User manual
│   ├── OfflinePDFEditor/
│   │   ├── OfflinePDFEditorView.swift    # Offline editor UI
│   │   └── MANUAL.md                     # User manual
│   ├── ContentView.swift                 # Main tab view
│   └── PDFViewer_POCApp.swift            # App entry point
└── README.md                             # This file
```

## Getting Started

### Requirements

- Xcode 14.0 or later
- iOS 15.0 or later
- Swift 5.0 or later

### Installation

1. Clone or download the project
2. Open `PDFViewer_POC.xcodeproj` in Xcode
3. Select your development team in Signing & Capabilities
4. Build and run on a device or simulator

### Usage

1. **Launch the app**: You'll see two tabs - "Online" and "Offline"
2. **Online Editor**:
   - Enter a PDF URL
   - Tap "Load PDF"
   - Start annotating
   - Tap "Download" to save annotated PDF
3. **Offline Editor**:
   - Tap "Select PDF"
   - Choose a PDF from your device
   - Start annotating
   - Tap "Download" to save annotated PDF

## Documentation

- **[Online PDF Editor Manual](OnlinePDFEditor/MANUAL.md)**: Complete guide for online scenario
- **[Offline PDF Editor Manual](OfflinePDFEditor/MANUAL.md)**: Complete guide for offline scenario

## Key Implementation Details

### Annotation Tools

Tools are implemented using PencilKit's `PKInkingTool`:
- Pen: Standard pen tool
- Marker: 1.5x width multiplier
- Highlighter: 2x width, 30% opacity
- Eraser: Vector eraser tool

### Undo/Redo

Uses PencilKit's built-in `UndoManager`:
- Automatic undo/redo support
- Per-stroke undo capability
- State managed by `PKCanvasView`

### PDF Annotation Application

When downloading, annotations are converted to PDF annotations:
1. `PKDrawing` is rendered to an image
2. Image is embedded as PDF annotation
3. Original PDF content is preserved
4. Annotations are non-destructive

## Production Considerations

### Online Scenario

For production deployment, you'll need:

1. **Backend Infrastructure**:
   - WebSocket server for real-time communication
   - Database for storing annotation data
   - PDF processing service for merging
   - Authentication system

2. **API Endpoints**:
   ```
   POST /api/pdf/{id}/annotations    # Send annotation update
   GET  /api/pdf/{id}/annotations    # Get current annotations
   GET  /api/pdf/{id}/download        # Download merged PDF
   WebSocket: ws://api/pdf/{id}      # Real-time updates
   ```

3. **Scalability**:
   - Message queue (Redis, RabbitMQ)
   - Load balancing
   - CDN for PDF delivery
   - Caching strategy

4. **Security**:
   - Encrypt annotation data
   - User authentication
   - Rate limiting
   - Input validation

### Offline Scenario

The offline scenario is production-ready but could benefit from:
- Multi-page annotation support
- Annotation export formats
- Batch processing
- Cloud sync (optional)

## Limitations (Current POC)

1. **Online Scenario**:
   - Uses local storage simulation (UserDefaults)
   - No real WebSocket connection
   - Single page annotation support
   - No conflict resolution

2. **Offline Scenario**:
   - Annotations apply to first page only
   - No multi-page navigation
   - Basic file management

## Future Enhancements

- [ ] Multi-page annotation support
- [ ] Real-time collaboration with WebSocket
- [ ] Conflict resolution (OT/CRDT)
- [ ] User presence indicators
- [ ] Annotation version history
- [ ] Export to multiple formats
- [ ] Cloud storage integration
- [ ] Search within PDFs
- [ ] Text annotation support
- [ ] Shape tools (rectangles, circles, arrows)

## Troubleshooting

### Common Issues

**PDF won't load (Online)**:
- Check internet connection
- Verify URL is accessible
- Ensure URL returns valid PDF

**PDF won't load (Offline)**:
- Check file is valid PDF
- Ensure sufficient storage
- Try selecting file again

**Annotations not appearing**:
- Verify tool is selected
- Check tool width > 0
- Try changing color

**Download fails**:
- Check storage space
- Ensure PDF is loaded
- Try again after moment

## Contributing

This is a proof-of-concept project. For production use:
1. Implement proper backend infrastructure
2. Add authentication and authorization
3. Implement conflict resolution
4. Add comprehensive error handling
5. Add unit and integration tests

## License

This project is provided as-is for demonstration purposes.

## Support

For questions or issues:
- Review the manual files in each scenario folder
- Check code comments for implementation details
- Contact the development team

## Version

- **Version**: 1.0.0
- **Last Updated**: January 2026
- **Minimum iOS**: 15.0
- **Swift Version**: 5.0
