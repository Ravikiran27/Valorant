import 'package:cloud_firestore/cloud_firestore.dart';

class FeedPost {
  final String? id;
  final String type; // 'text', 'image', 'video'
  final String? contentUrl; // URL for image/video, null for text
  final String caption;
  final String authorId;
  final String authorName;
  final DateTime timestamp;
  final DateTime? updatedAt;

  FeedPost({
    this.id,
    required this.type,
    this.contentUrl,
    required this.caption,
    required this.authorId,
    required this.authorName,
    required this.timestamp,
    this.updatedAt,
  });

  // Factory constructor to create FeedPost from Firestore document
  factory FeedPost.fromFirestore(Map<String, dynamic> data, String documentId) {
    return FeedPost(
      id: documentId,
      type: data['type'] ?? 'text',
      contentUrl: data['contentUrl'],
      caption: data['caption'] ?? '',
      authorId: data['authorId'] ?? '',
      authorName: data['authorName'] ?? '',
      timestamp: data['timestamp'] != null
          ? (data['timestamp'] as Timestamp).toDate()
          : DateTime.now(),
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] as Timestamp).toDate()
          : null,
    );
  }

  // Convert FeedPost to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'type': type,
      'contentUrl': contentUrl,
      'caption': caption,
      'authorId': authorId,
      'authorName': authorName,
      'timestamp': Timestamp.fromDate(timestamp),
      'updatedAt': updatedAt != null
          ? Timestamp.fromDate(updatedAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  // Check if post has media content
  bool get hasMedia => contentUrl != null && contentUrl!.isNotEmpty;

  // Check if post is text only
  bool get isTextOnly => type == 'text' || !hasMedia;

  // Check if post is image
  bool get isImage => type == 'image' && hasMedia;

  // Check if post is video
  bool get isVideo => type == 'video' && hasMedia;

  // Get file extension from URL
  String? get fileExtension {
    if (!hasMedia) return null;
    return contentUrl!.split('.').last.toLowerCase();
  }

  // Check if media is supported image format
  bool get isSupportedImage {
    if (!isImage) return false;
    final supportedFormats = ['jpg', 'jpeg', 'png', 'gif', 'webp'];
    return supportedFormats.contains(fileExtension);
  }

  // Check if media is supported video format
  bool get isSupportedVideo {
    if (!isVideo) return false;
    final supportedFormats = ['mp4', 'avi', 'mov', 'webm'];
    return supportedFormats.contains(fileExtension);
  }

  // Copy with method for updates
  FeedPost copyWith({
    String? id,
    String? type,
    String? contentUrl,
    String? caption,
    String? authorId,
    String? authorName,
    DateTime? timestamp,
    DateTime? updatedAt,
  }) {
    return FeedPost(
      id: id ?? this.id,
      type: type ?? this.type,
      contentUrl: contentUrl ?? this.contentUrl,
      caption: caption ?? this.caption,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      timestamp: timestamp ?? this.timestamp,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'FeedPost(id: $id, type: $type, caption: $caption, author: $authorName)';
  }
}

enum FeedPostType { text, image, video }
