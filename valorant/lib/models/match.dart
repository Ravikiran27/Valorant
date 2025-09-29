import 'package:cloud_firestore/cloud_firestore.dart';

class Match {
  final String? id;
  final String teamA;
  final String teamB;
  final int teamAScore;
  final int teamBScore;
  final String status; // 'upcoming', 'live', 'completed'
  final DateTime datetime;
  final String venue;
  final String? description;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Match({
    this.id,
    required this.teamA,
    required this.teamB,
    this.teamAScore = 0,
    this.teamBScore = 0,
    required this.status,
    required this.datetime,
    required this.venue,
    this.description,
    this.createdAt,
    this.updatedAt,
  });

  // Factory constructor to create Match from Firestore document
  factory Match.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Match(
      id: documentId,
      teamA: data['teamA'] ?? '',
      teamB: data['teamB'] ?? '',
      teamAScore: data['teamAScore'] ?? 0,
      teamBScore: data['teamBScore'] ?? 0,
      status: data['status'] ?? 'upcoming',
      datetime: data['datetime'] != null
          ? (data['datetime'] as Timestamp).toDate()
          : DateTime.now(),
      venue: data['venue'] ?? '',
      description: data['description'],
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] as Timestamp).toDate()
          : null,
    );
  }

  // Convert Match to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'teamA': teamA,
      'teamB': teamB,
      'teamAScore': teamAScore,
      'teamBScore': teamBScore,
      'status': status,
      'datetime': Timestamp.fromDate(datetime),
      'venue': venue,
      'description': description,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'updatedAt': updatedAt != null
          ? Timestamp.fromDate(updatedAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  // Get winner team
  String? get winner {
    if (status == 'completed') {
      if (teamAScore > teamBScore) return teamA;
      if (teamBScore > teamAScore) return teamB;
      return 'Draw';
    }
    return null;
  }

  // Get score display
  String get scoreDisplay => '$teamAScore - $teamBScore';

  // Check if match is live
  bool get isLive => status == 'live';

  // Check if match is upcoming
  bool get isUpcoming => status == 'upcoming';

  // Check if match is completed
  bool get isCompleted => status == 'completed';

  // Get team A color (green if winning, red if losing)
  MatchTeamStatus get teamAStatus {
    if (status != 'live' && status != 'completed') {
      return MatchTeamStatus.neutral;
    }
    if (teamAScore > teamBScore) return MatchTeamStatus.winning;
    if (teamAScore < teamBScore) return MatchTeamStatus.losing;
    return MatchTeamStatus.draw;
  }

  // Get team B color (green if winning, red if losing)
  MatchTeamStatus get teamBStatus {
    if (status != 'live' && status != 'completed') {
      return MatchTeamStatus.neutral;
    }
    if (teamBScore > teamAScore) return MatchTeamStatus.winning;
    if (teamBScore < teamAScore) return MatchTeamStatus.losing;
    return MatchTeamStatus.draw;
  }

  // Copy with method for updates
  Match copyWith({
    String? id,
    String? teamA,
    String? teamB,
    int? teamAScore,
    int? teamBScore,
    String? status,
    DateTime? datetime,
    String? venue,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Match(
      id: id ?? this.id,
      teamA: teamA ?? this.teamA,
      teamB: teamB ?? this.teamB,
      teamAScore: teamAScore ?? this.teamAScore,
      teamBScore: teamBScore ?? this.teamBScore,
      status: status ?? this.status,
      datetime: datetime ?? this.datetime,
      venue: venue ?? this.venue,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() {
    return 'Match(id: $id, teamA: $teamA, teamB: $teamB, score: $scoreDisplay, status: $status)';
  }
}

enum MatchTeamStatus { winning, losing, draw, neutral }
