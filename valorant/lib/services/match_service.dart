import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/match.dart';

class MatchService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get all matches stream
  Stream<List<Match>> getMatchesStream() {
    return _firestore
        .collection('matches')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => Match.fromFirestore(doc.data(), doc.id))
                  .toList()
                ..sort((a, b) => a.datetime.compareTo(b.datetime)),
        );
  }

  // Get upcoming matches
  Stream<List<Match>> getUpcomingMatches() {
    return _firestore
        .collection('matches')
        .where('status', isEqualTo: 'upcoming')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => Match.fromFirestore(doc.data(), doc.id))
                  .where((match) => match.datetime.isAfter(DateTime.now()))
                  .toList()
                ..sort((a, b) => a.datetime.compareTo(b.datetime)),
        );
  }

  // Get live matches
  Stream<List<Match>> getLiveMatches() {
    return _firestore
        .collection('matches')
        .where('status', isEqualTo: 'live')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => Match.fromFirestore(doc.data(), doc.id))
                  .toList()
                ..sort((a, b) => a.datetime.compareTo(b.datetime)),
        );
  }

  // Get completed matches
  Stream<List<Match>> getCompletedMatches() {
    return _firestore
        .collection('matches')
        .where('status', isEqualTo: 'completed')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs
                  .map((doc) => Match.fromFirestore(doc.data(), doc.id))
                  .toList()
                ..sort((a, b) => b.datetime.compareTo(a.datetime)),
        );
  }

  // Create match (admin only)
  Future<void> createMatch(Match match) async {
    try {
      await _firestore.collection('matches').add(match.toFirestore());
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }

  // Update match (admin only)
  Future<void> updateMatch(String matchId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection('matches').doc(matchId).update({
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }

  // Update match score (admin only)
  Future<void> updateMatchScore(
    String matchId,
    int teamAScore,
    int teamBScore,
  ) async {
    try {
      await _firestore.collection('matches').doc(matchId).update({
        'teamAScore': teamAScore,
        'teamBScore': teamBScore,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }

  // Update match status (admin only)
  Future<void> updateMatchStatus(String matchId, String status) async {
    try {
      await _firestore.collection('matches').doc(matchId).update({
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }

  // Delete match (admin only)
  Future<void> deleteMatch(String matchId) async {
    try {
      await _firestore.collection('matches').doc(matchId).delete();
    } catch (e) {
      print(e.toString());
      rethrow;
    }
  }
}
