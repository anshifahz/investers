import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';

class ADD extends StatefulWidget {
  const ADD({super.key});

  @override
  State<ADD> createState() => _ADDState();
}

class _ADDState extends State<ADD> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  File? imageFile;
  File? videoFile;
  File? documentFile;

  final ImagePicker _picker = ImagePicker();

  // 📸 Pick Image
  Future<void> pickImage() async {
    try {
      final XFile? picked = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (picked != null) {
        setState(() {
          imageFile = File(picked.path);
        });
        _showSnackBar('Image selected successfully');
      }
    } catch (e) {
      debugPrint("Image error: $e");
      _showErrorSnackBar('Failed to pick image');
    }
  }

  // 🎥 Pick Video - This is your video picker function
  Future<void> pickVideo() async {
    try {
      // This line picks video from gallery
      final XFile? picked = await _picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 10), // Optional: limit video duration
      );

      if (picked != null) {
        // Get file size to check if it's too large
        final file = File(picked.path);
        final fileSize = await file.length();
        const maxSize = 100 * 1024 * 1024; // 100 MB limit

        if (fileSize > maxSize) {
          _showErrorSnackBar('Video file is too large (max 100MB)');
          return;
        }

        setState(() {
          videoFile = file;
        });
        _showSnackBar('Video selected successfully');
      }
    } catch (e) {
      debugPrint("Video error: $e");
      _showErrorSnackBar('Failed to pick video');
    }
  }

  // Alternative: Pick video using file_picker if you want more control
  Future<void> pickVideoAlternative() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.video,
        allowMultiple: false,
        allowedExtensions: ['mp4', 'mov', 'avi', 'mkv', 'flv'],
      );

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final fileSize = await file.length();
        const maxSize = 100 * 1024 * 1024; // 100 MB

        if (fileSize > maxSize) {
          _showErrorSnackBar('Video file is too large (max 100MB)');
          return;
        }

        setState(() {
          videoFile = file;
        });
        _showSnackBar('Video selected: ${result.files.single.name}');
      }
    } catch (e) {
      debugPrint("Video picker error: $e");
      _showErrorSnackBar('Failed to pick video');
    }
  }

  // 📄 Pick Document
  Future<void> pickDocument() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
      );

      if (result != null && result.files.single.path != null) {
        setState(() {
          documentFile = File(result.files.single.path!);
        });
        _showSnackBar('Document selected: ${result.files.single.name}');
      }
    } catch (e) {
      debugPrint("Document error: $e");
      _showErrorSnackBar('Failed to pick document');
    }
  }

  // Helper methods for snackbars
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Idea'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Idea Title',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: _descController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 25),

            _uploadTile(
              icon: Icons.image,
              title: imageFile == null ? 'Upload Image' : 'Image Selected',
              subtitle: imageFile?.path.split('/').last ?? '',
              color: Colors.orange,
              onTap: pickImage,
            ),

            if (imageFile != null)
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(imageFile!, height: 150, fit: BoxFit.cover),
                ),
              ),

            _uploadTile(
              icon: Icons.videocam,
              title: videoFile == null ? 'Upload Video' : 'Video Selected',
              subtitle: videoFile?.path.split('/').last ?? '',
              color: Colors.green,
              onTap: pickVideo, // or use pickVideoAlternative
            ),

            if (videoFile != null)
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 16),
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.videocam, size: 50, color: Colors.green),
                        const SizedBox(height: 8),
                        Text(
                          videoFile!.path.split('/').last,
                          style: const TextStyle(fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        ElevatedButton.icon(
                          onPressed: () {
                            // You could add video preview functionality here
                          },
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Preview'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            _uploadTile(
              icon: Icons.insert_drive_file,
              title: documentFile == null
                  ? 'Upload Document (PDF/DOC)'
                  : 'Document Selected',
              subtitle: documentFile?.path.split('/').last ?? '',
              color: Colors.purple,
              onTap: pickDocument,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // Validate inputs
                  if (_titleController.text.isEmpty) {
                    _showErrorSnackBar('Please enter a title');
                    return;
                  }

                  if (_descController.text.isEmpty) {
                    _showErrorSnackBar('Please enter a description');
                    return;
                  }

                  // Here you would typically upload to your backend
                  _showSnackBar('Idea Submitted Successfully');
                  
                  // Clear form after submission
                  Future.delayed(const Duration(seconds: 2), () {
                    setState(() {
                      _titleController.clear();
                      _descController.clear();
                      imageFile = null;
                      videoFile = null;
                      documentFile = null;
                    });
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Submit Idea',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _uploadTile({
    required IconData icon,
    required String title,
    String subtitle = '',
    required Color color,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.4)),
            color: color.withOpacity(0.08),
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 16)),
                    if (subtitle.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          subtitle,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
              ),
              if (subtitle.isNotEmpty)
                Icon(Icons.check_circle, color: color, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}