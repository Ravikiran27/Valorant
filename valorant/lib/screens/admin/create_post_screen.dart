import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import '../../services/feed_service.dart';
import '../../services/simple_auth_service.dart';
import '../../models/feed_post.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _captionController = TextEditingController();
  final FeedService _feedService = FeedService();
  final ImagePicker _picker = ImagePicker();

  File? _selectedFile;
  String _postType = 'text';
  bool _isLoading = false;

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _selectedFile = File(image.path);
          _postType = 'image';
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _pickVideo() async {
    try {
      final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);
      if (video != null) {
        setState(() {
          _selectedFile = File(video.path);
          _postType = 'video';
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking video: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _removeMedia() {
    setState(() {
      _selectedFile = null;
      _postType = 'text';
    });
  }

  Future<void> _createPost() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final authService = Provider.of<SimpleAuthService>(
        context,
        listen: false,
      );
      if (!authService.isLoggedIn) {
        throw Exception('User not authenticated');
      }

      String? contentUrl;

      // Upload media if selected
      if (_selectedFile != null) {
        final fileName =
            '${DateTime.now().millisecondsSinceEpoch}_${_selectedFile!.path.split('/').last}';
        contentUrl = await _feedService.uploadMedia(_selectedFile!, fileName);
        if (contentUrl == null) {
          throw Exception('Failed to upload media');
        }
      }

      final post = FeedPost(
        type: _postType,
        contentUrl: contentUrl,
        caption: _captionController.text.trim(),
        authorId: authService.userId,
        authorName: authService.displayName,
        timestamp: DateTime.now(),
      );

      await _feedService.createFeedPost(post);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Post created successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error creating post: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Post'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Caption
              TextFormField(
                controller: _captionController,
                decoration: const InputDecoration(
                  labelText: 'Caption',
                  hintText: 'What\'s happening?',
                  prefixIcon: Icon(Icons.text_fields),
                ),
                maxLines: 4,
                validator: (value) {
                  if ((value == null || value.trim().isEmpty) &&
                      _selectedFile == null) {
                    return 'Please enter a caption or select media';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Media preview
              if (_selectedFile != null) ...[
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(
                          _postType == 'image'
                              ? Icons.image
                              : Icons.video_library,
                          color: _postType == 'image'
                              ? Colors.blue
                              : Colors.red,
                        ),
                        title: Text(
                          _postType == 'image'
                              ? 'Image Selected'
                              : 'Video Selected',
                        ),
                        subtitle: Text(_selectedFile!.path.split('/').last),
                        trailing: IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: _removeMedia,
                        ),
                      ),
                      if (_postType == 'image') ...[
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Image.file(
                            _selectedFile!,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Media selection buttons
              if (_selectedFile == null) ...[
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _pickImage,
                        icon: const Icon(Icons.image),
                        label: const Text('Add Image'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _pickVideo,
                        icon: const Icon(Icons.video_library),
                        label: const Text('Add Video'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],

              // Post type indicator
              Card(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        _postType == 'text'
                            ? Icons.text_fields
                            : _postType == 'image'
                            ? Icons.image
                            : Icons.video_library,
                        color: Theme.of(context).primaryColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Post Type: ${_postType.toUpperCase()}',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Create button
              ElevatedButton(
                onPressed: _isLoading ? null : _createPost,
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : const Text('Create Post'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
