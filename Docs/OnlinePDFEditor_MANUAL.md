# Online PDF Editor - User Manual

## Overview

The Online PDF Editor allows you to edit PDFs from a URL with real-time collaborative annotation capabilities. This solution is optimized for large PDF files by only syncing annotation data, not the entire PDF file.

## Key Features

- **Load PDF from URL**: Enter any PDF URL to load and view the document
- **Real-time Collaboration**: Annotations are synced in real-time (simulated in this POC)
- **Annotation Tools**: Pen, Marker, Highlighter, and Eraser
- **Undo/Redo**: Full undo/redo support for all annotations
- **Color Selection**: Choose from multiple colors for annotations
- **Width Adjustment**: Adjust tool width from 1-20 pixels
- **Download Annotated PDF**: Save the PDF with all annotations applied

## How It Works

### Architecture for Large PDF Files

**Problem**: Large PDF files (100MB+) cannot be efficiently uploaded/downloaded repeatedly for real-time editing.

**Solution**: 
1. **Original PDF stays on server**: The PDF file is stored once on the server
2. **Only annotation data is synced**: Annotation data (PKDrawing) is typically < 100KB, making real-time sync feasible
3. **Server-side merging**: When needed, the server merges annotations with the original PDF
4. **Efficient updates**: Only changed annotation data is transmitted, not the entire PDF

### Data Flow

```
┌─────────────┐         ┌──────────────┐         ┌─────────────┐
│   Client    │         │    Server    │         │   Client    │
│     1       │────────▶│              │◀────────│      2      │
└─────────────┘         └──────────────┘         └─────────────┘
     │                        │                        │
     │ 1. Load PDF URL        │                        │
     │───────────────────────▶│                        │
     │                        │                        │
     │ 2. PDF Document         │                        │
     │◀───────────────────────│                        │
     │                        │                        │
     │ 3. Annotation Data      │                        │
     │    (PKDrawing, ~50KB)  │                        │
     │───────────────────────▶│                        │
     │                        │                        │
     │                        │ 4. Broadcast to        │
     │                        │    other clients       │
     │                        │───────────────────────▶│
     │                        │                        │
     │ 5. Updated Annotations │                        │
     │◀───────────────────────│                        │
     │                        │                        │
     │ 6. Download Request    │                        │
     │───────────────────────▶│                        │
     │                        │                        │
     │ 7. Merged PDF          │                        │
     │    (Server merges      │                        │
     │     annotations)       │                        │
     │◀───────────────────────│                        │
```

## Usage Instructions

### 1. Loading a PDF

1. Open the **Online PDF Editor** tab
2. Enter a valid PDF URL in the text field (e.g., `https://example.com/document.pdf`)
3. Tap **"Load PDF"**
4. Wait for the PDF to load (progress indicator will show)

### 2. Selecting Annotation Tools

- **Pen**: Draw precise lines and shapes
- **Marker**: Draw with a thicker stroke
- **Highlighter**: Semi-transparent highlighting (30% opacity)
- **Eraser**: Remove annotations

Tap any tool icon in the toolbar to select it.

### 3. Customizing Annotations

**Change Color**:
1. Tap the colored circle button in the toolbar
2. Select a color from the palette

**Adjust Width**:
1. Tap the lineweight icon in the toolbar
2. Use the slider to adjust width (1-20 pixels)

### 4. Undo/Redo

- **Undo**: Tap the backward arrow (←) button
- **Redo**: Tap the forward arrow (→) button

Buttons are disabled when undo/redo is not available.

### 5. Clearing Annotations

Tap the trash icon to clear all annotations from the current canvas.

### 6. Downloading Annotated PDF

1. Tap **"Download"** in the navigation bar
2. The app will:
   - Apply all annotations to the PDF
   - Save the file to your device
   - Open the share sheet for sharing/saving

## Technical Implementation

### Annotation Sync Manager

The `AnnotationSyncManager` class handles:
- Connection to backend (WebSocket simulation)
- Sending annotation data (PKDrawing) to server
- Receiving updates from other users
- Periodic synchronization

### Data Format

Annotations are stored as `PKDrawing` objects, which can be serialized to `Data`:
- Typical size: 10-100KB (depending on complexity)
- Format: PencilKit's native binary format
- Efficient for network transmission

### Backend Requirements (Production)

For production use, you'll need:

1. **WebSocket Server**: For real-time bidirectional communication
2. **Database**: Store annotation data per PDF URL
3. **PDF Processing Service**: Merge annotations with original PDF on-demand
4. **Authentication**: User identification for collaborative editing

### Example Backend API

```swift
// Send annotation update
POST /api/pdf/{pdfId}/annotations
Body: {
    "userId": "user123",
    "annotationData": <PKDrawing binary data>,
    "timestamp": "2026-01-16T10:30:00Z"
}

// Receive annotation updates
WebSocket: ws://api.example.com/pdf/{pdfId}/annotations
Message: {
    "userId": "user456",
    "annotationData": <PKDrawing binary data>,
    "timestamp": "2026-01-16T10:30:01Z"
}

// Download merged PDF
GET /api/pdf/{pdfId}/download
Response: PDF file with annotations merged
```

## Limitations (POC)

This is a proof-of-concept implementation. Current limitations:

1. **Local Storage Simulation**: Uses UserDefaults instead of real backend
2. **Single Page Support**: Annotations apply to first page only
3. **No User Identification**: All users see same annotations
4. **No Conflict Resolution**: Last write wins

## Production Considerations

1. **Conflict Resolution**: Implement operational transforms or CRDTs
2. **User Presence**: Show who's currently editing
3. **Version History**: Track annotation changes over time
4. **Offline Support**: Queue annotations when offline, sync when online
5. **Security**: Encrypt annotation data in transit and at rest
6. **Scalability**: Use message queues (Redis, RabbitMQ) for high concurrency

## Troubleshooting

**PDF won't load**:
- Check internet connection
- Verify URL is accessible and returns a valid PDF
- Ensure URL uses HTTPS

**Annotations not syncing**:
- Check network connectivity
- Verify backend service is running
- Check console logs for errors

**Download fails**:
- Ensure sufficient storage space
- Check file permissions
- Try again after a moment

## Support

For issues or questions, refer to the main project documentation or contact the development team.
