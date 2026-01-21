# Offline PDF Editor - User Manual

## Overview

The Offline PDF Editor allows you to load PDFs from your device, annotate them locally, and download the annotated version. All processing happens on-device with no internet connection required.

## Key Features

- **Load PDF from Device**: Select PDFs from Files app or iCloud Drive
- **Local Editing**: All annotations are processed on-device
- **Annotation Tools**: Pen, Marker, Highlighter, and Eraser
- **Undo/Redo**: Full undo/redo support for all annotations
- **Color Selection**: Choose from multiple colors for annotations
- **Width Adjustment**: Adjust tool width from 1-20 pixels
- **Download Annotated PDF**: Save annotated PDF to device or share

## Usage Instructions

### 1. Loading a PDF

1. Open the **Offline PDF Editor** tab
2. Tap **"Select PDF"** in the navigation bar (or "Choose PDF File" button)
3. Navigate to your PDF file in the document picker
4. Select the PDF file
5. The PDF will load and be ready for annotation

**Supported Sources**:
- Files app
- iCloud Drive
- Other document providers
- Local device storage

### 2. Selecting Annotation Tools

The toolbar at the top provides four annotation tools:

- **Pen** (Pencil icon): Draw precise lines and shapes
  - Best for: Detailed drawings, signatures, precise annotations
  - Default width: 5 pixels

- **Marker** (Pencil tip icon): Draw with a thicker stroke
  - Best for: Emphasizing text, bold annotations
  - Default width: 7.5 pixels (1.5x pen width)

- **Highlighter** (Highlighter icon): Semi-transparent highlighting
  - Best for: Highlighting text, marking important sections
  - Default opacity: 30%
  - Default width: 10 pixels (2x pen width)

- **Eraser** (Eraser icon): Remove annotations
  - Best for: Correcting mistakes, removing unwanted marks
  - Mode: Vector eraser (removes strokes precisely)

Tap any tool icon to select it. The selected tool will be highlighted.

### 3. Customizing Annotations

#### Changing Color

1. Tap the **colored circle** button in the toolbar
2. A color palette will appear
3. Tap any color to select it
4. The color picker will close automatically

**Available Colors**:
- Red, Orange, Yellow, Green
- Blue, Purple, Pink, Brown
- Black, Gray

#### Adjusting Width

1. Tap the **lineweight icon** (≡) in the toolbar
2. A slider will appear
3. Drag the slider to adjust width (1-20 pixels)
4. The current width is displayed above the slider
5. Tap outside the slider to close it

**Width Guidelines**:
- 1-3 pixels: Fine details, signatures
- 4-8 pixels: Normal writing, annotations
- 9-15 pixels: Emphasizing, marking
- 16-20 pixels: Bold highlights, large marks

### 4. Undo/Redo

**Undo**:
- Tap the **backward arrow** (↶) button
- Reverses the last annotation action
- Button is disabled (grayed out) when nothing to undo

**Redo**:
- Tap the **forward arrow** (↷) button
- Re-applies a previously undone action
- Button is disabled (grayed out) when nothing to redo

**Tips**:
- Undo/redo works across all tools
- Each stroke is a separate undoable action
- Clearing the canvas cannot be undone

### 5. Clearing Annotations

1. Tap the **trash icon** (🗑️) in the toolbar
2. All annotations on the current canvas will be removed
3. **Warning**: This action cannot be undone

### 6. Starting a New PDF

1. Tap **"New PDF"** in the navigation bar (top left)
2. Current PDF and annotations will be cleared
3. You'll return to the document picker screen

### 7. Downloading Annotated PDF

1. After annotating your PDF, tap **"Download"** in the navigation bar
2. The app will:
   - Apply all annotations to the PDF
   - Create a new PDF file with annotations embedded
   - Save to device Documents directory
   - Open the share sheet

**Share Sheet Options**:
- Save to Files
- Share via AirDrop
- Send via Mail, Messages
- Save to Photos (if supported)
- Open in other apps
- Copy to clipboard

**File Location**:
- Saved to: `Documents/annotated_[filename].pdf`
- Original file is not modified
- Each download creates a new file

## Technical Details

### How Annotations Work

1. **PencilKit Canvas**: Annotations are drawn on a transparent `PKCanvasView` overlay
2. **Vector Graphics**: All annotations are stored as vector data (not raster)
3. **PDF Integration**: When downloading, annotations are converted to PDF annotations
4. **Non-destructive**: Original PDF content is never modified

### Annotation Storage

- Annotations are stored in memory as `PKDrawing` objects
- When downloading, annotations are rendered as images and embedded in PDF
- Each page can have separate annotations (future enhancement)

### File Format

The downloaded PDF:
- Maintains original PDF structure
- Adds annotation layer as PDF annotations
- Compatible with all PDF viewers
- Preserves text selection and search

## Best Practices

### For Best Results

1. **Use Appropriate Tools**:
   - Use Pen for precise annotations
   - Use Highlighter for text highlighting
   - Use Marker for emphasis

2. **Color Selection**:
   - Use high contrast colors for visibility
   - Avoid light colors on light backgrounds
   - Use consistent colors for similar annotations

3. **Width Settings**:
   - Start with default width
   - Adjust based on PDF size and zoom level
   - Thinner for detailed work, thicker for emphasis

4. **Workflow**:
   - Review PDF before annotating
   - Use undo liberally to correct mistakes
   - Save/download frequently for important work

### Performance Tips

- Large PDFs (>50MB) may take longer to process
- Complex annotations may slow down rendering
- Clear canvas if performance degrades
- Close and reopen app if memory issues occur

## Troubleshooting

### PDF Won't Load

**Symptoms**: Document picker opens but PDF doesn't load

**Solutions**:
- Ensure file is a valid PDF (check file extension)
- Try selecting the file again
- Check if file is corrupted (try opening in another app)
- Ensure sufficient device storage

### Annotations Not Appearing

**Symptoms**: Drawing but nothing shows

**Solutions**:
- Check that a tool is selected (highlighted in toolbar)
- Ensure tool width is not set to minimum
- Try changing color
- Clear canvas and try again

### Download Fails

**Symptoms**: Download button doesn't work or shows error

**Solutions**:
- Check available storage space (need space for PDF + annotations)
- Ensure PDF is loaded (not just document picker)
- Try again after a moment
- Restart app if issue persists

### App Crashes

**Symptoms**: App closes unexpectedly

**Solutions**:
- Close other apps to free memory
- Restart device
- Try with a smaller PDF file
- Update to latest app version

### Undo/Redo Not Working

**Symptoms**: Buttons are always disabled

**Solutions**:
- Make some annotations first
- Undo/redo works per drawing session
- Clearing canvas resets undo history

## File Management

### Finding Downloaded PDFs

1. Open **Files** app
2. Navigate to **On My iPhone/iPad**
3. Find your app name
4. Open **Documents** folder
5. Your annotated PDFs will be here

### Organizing Files

- Downloaded files use format: `annotated_[original_filename].pdf`
- Each download creates a new file (original not overwritten)
- You can rename files in Files app
- Delete old versions to save space

### Sharing Files

**Via Share Sheet**:
- Tap Download, then use share sheet options
- Choose destination (Files, Mail, Messages, etc.)

**Via Files App**:
- Open Files app
- Navigate to app's Documents folder
- Long-press file → Share

## Advanced Features

### Multi-Page Support

Currently, annotations apply to the first page. Future versions will support:
- Per-page annotations
- Page navigation
- Page-specific tool settings

### Export Options

Future enhancements may include:
- Export as image (PNG, JPEG)
- Export annotations only
- Batch processing
- Custom export formats

## Privacy & Security

- **No Internet Required**: All processing happens on-device
- **No Data Collection**: Annotations never leave your device
- **Local Storage Only**: Files saved only to your device
- **No Backend**: No server communication or data transmission

## Support

For additional help:
- Check main project documentation
- Review code comments in source files
- Contact development team for issues

## Version Information

- **Minimum iOS**: 15.0
- **Frameworks Used**: PDFKit, PencilKit, SwiftUI
- **Last Updated**: January 2026
