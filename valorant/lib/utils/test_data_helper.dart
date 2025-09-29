import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TestDataHelper {
  static Future<void> addSampleMatches() async {
    final firestore = FirebaseFirestore.instance;

    final sampleMatches = [
      {
        'teamA': 'Real Madrid',
        'teamB': 'Barcelona',
        'teamAScore': 0,
        'teamBScore': 0,
        'status': 'upcoming',
        'datetime': Timestamp.fromDate(
          DateTime.now().add(const Duration(days: 1)),
        ),
        'venue': 'Santiago Bernabéu',
        'description': 'El Clásico - La Liga match',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'teamA': 'Manchester United',
        'teamB': 'Manchester City',
        'teamAScore': 2,
        'teamBScore': 1,
        'status': 'completed',
        'datetime': Timestamp.fromDate(
          DateTime.now().subtract(const Duration(days: 2)),
        ),
        'venue': 'Old Trafford',
        'description': 'Manchester Derby - Premier League',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'teamA': 'Liverpool',
        'teamB': 'Chelsea',
        'teamAScore': 1,
        'teamBScore': 1,
        'status': 'live',
        'datetime': Timestamp.fromDate(
          DateTime.now().subtract(const Duration(minutes: 30)),
        ),
        'venue': 'Anfield',
        'description': 'Premier League - Live match',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
      {
        'teamA': 'Arsenal',
        'teamB': 'Tottenham',
        'teamAScore': 0,
        'teamBScore': 0,
        'status': 'upcoming',
        'datetime': Timestamp.fromDate(
          DateTime.now().add(const Duration(hours: 6)),
        ),
        'venue': 'Emirates Stadium',
        'description': 'North London Derby - Premier League',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      },
    ];

    try {
      for (final match in sampleMatches) {
        await firestore.collection('matches').add(match);
      }
      debugPrint('Sample matches added successfully!');
    } catch (e) {
      debugPrint('Error adding sample matches: $e');
    }
  }

  static Future<void> addSamplePosts() async {
    final firestore = FirebaseFirestore.instance;

    final samplePosts = [
      {
        'title': 'Welcome to SportsMatch Manager',
        'content':
            'Stay updated with the latest matches, scores, and sports news. Follow your favorite teams and never miss a game!',
        'authorId': 'admin_user',
        'authorName': 'System Administrator',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'likes': 15,
        'comments': 3,
        'imageUrl': null,
      },
      {
        'title': 'El Clásico Preview',
        'content':
            'The most anticipated match of the season is coming tomorrow. Real Madrid vs Barcelona at Santiago Bernabéu. Don\'t miss this epic encounter!',
        'authorId': 'admin_user',
        'authorName': 'System Administrator',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'likes': 28,
        'comments': 7,
        'imageUrl': null,
      },
      {
        'title': 'Manchester Derby Results',
        'content':
            'What a match! Manchester United defeated Manchester City 2-1 in a thrilling encounter at Old Trafford. Goals from Rashford and Bruno sealed the victory.',
        'authorId': 'admin_user',
        'authorName': 'System Administrator',
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'likes': 42,
        'comments': 12,
        'imageUrl': null,
      },
    ];

    try {
      for (final post in samplePosts) {
        await firestore.collection('feed').add(post);
      }
      debugPrint('Sample posts added successfully!');
    } catch (e) {
      debugPrint('Error adding sample posts: $e');
    }
  }
}
