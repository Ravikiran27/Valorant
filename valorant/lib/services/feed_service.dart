import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';
import '../models/feed_post.dart';

class FeedService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Get feed posts stream
  Stream<List<FeedPost>> getFeedPostsStream() {
    return _firestore
        .collection('feedPosts')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => FeedPost.fromFirestore(doc.data(), doc.id))
              .toList(),
        );
  }

  // Get paginated feed posts
  Future<List<FeedPost>> getFeedPosts({
    DocumentSnapshot? lastDocument,
    int limit = 10,
  }) async {
    Query query = _firestore
        .collection('feedPosts')
        .orderBy('timestamp', descending: true)
        .limit(limit);

    if (lastDocument != null) {
      query = query.startAfterDocument(lastDocument);
    }

    QuerySnapshot snapshot = await query.get();
    return snapshot.docs
        .map(
          (doc) => FeedPost.fromFirestore(
            doc.data() as Map<String, dynamic>,
            doc.id,
          ),
        )
        .toList();
  }

  // Upload media file to Firebase Storage
  Future<String?> uploadMedia(File file, String fileName) async {
    try {
      Reference ref = _storage.ref().child('feed_media/$fileName');
      UploadTask uploadTask = ref.putFile(file);
      TaskSnapshot taskSnapshot = await uploadTask;
      String downloadUrl = await taskSnapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  // Create feed post (admin only)
  Future<void> createFeedPost(FeedPost post) async {
    try {
      await _firestore.collection('feedPosts').add(post.toFirestore());
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }

  // Update feed post (admin only)
  Future<void> updateFeedPost(String postId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('feedPosts').doc(postId).update({
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }

  // Delete feed post (admin only)
  Future<void> deleteFeedPost(String postId) async {
    try {
      // Get the post to delete media if exists
      DocumentSnapshot doc = await _firestore
          .collection('feedPosts')
          .doc(postId)
          .get();
      if (doc.exists) {
        FeedPost post = FeedPost.fromFirestore(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );

        // Delete media from storage if exists
        if (post.contentUrl != null && post.contentUrl!.isNotEmpty) {
          try {
            Reference ref = _storage.refFromURL(post.contentUrl!);
            await ref.delete();
          } catch (e) {
            print('Error deleting media: $e');
          }
        }
      }

      // Delete the document
      await _firestore.collection('feedPosts').doc(postId).delete();
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }
}
