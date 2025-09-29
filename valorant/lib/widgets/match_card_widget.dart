import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/match.dart';
import '../utils/theme.dart';

class MatchCardWidget extends StatelessWidget {
  final Match match;

  const MatchCardWidget({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Match header with status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatusChip(),
                Text(
                  DateFormat('MMM dd, yyyy • HH:mm').format(match.datetime),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Teams and scores
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Team A
                Expanded(
                  child: _buildTeamSection(
                    teamName: match.teamA,
                    score: match.teamAScore,
                    status: match.teamAStatus,
                    isLeft: true,
                  ),
                ),

                // VS or Score separator
                Container(
                  width: 60,
                  alignment: Alignment.center,
                  child: match.isUpcoming
                      ? Text(
                          'VS',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[600],
                              ),
                        )
                      : Text(
                          match.scoreDisplay,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                ),

                // Team B
                Expanded(
                  child: _buildTeamSection(
                    teamName: match.teamB,
                    score: match.teamBScore,
                    status: match.teamBStatus,
                    isLeft: false,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Venue
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  match.venue,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
                ),
              ],
            ),

            // Description (if available)
            if (match.description != null && match.description!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                match.description!,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],

            // Live indicator
            if (match.isLive) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'LIVE',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip() {
    Color chipColor;
    String statusText;

    switch (match.status) {
      case 'upcoming':
        chipColor = Colors.blue;
        statusText = 'Upcoming';
        break;
      case 'live':
        chipColor = Colors.red;
        statusText = 'Live';
        break;
      case 'completed':
        chipColor = Colors.green;
        statusText = 'Completed';
        break;
      default:
        chipColor = Colors.grey;
        statusText = match.status.toUpperCase();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: chipColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: chipColor, width: 1),
      ),
      child: Text(
        statusText,
        style: TextStyle(
          color: chipColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTeamSection({
    required String teamName,
    required int score,
    required MatchTeamStatus status,
    required bool isLeft,
  }) {
    Color? teamColor;
    if (match.isLive || match.isCompleted) {
      switch (status) {
        case MatchTeamStatus.winning:
          teamColor = AppTheme.winningColor;
          break;
        case MatchTeamStatus.losing:
          teamColor = AppTheme.losingColor;
          break;
        case MatchTeamStatus.draw:
          teamColor = AppTheme.drawColor;
          break;
        case MatchTeamStatus.neutral:
          teamColor = null;
          break;
      }
    }

    return Column(
      crossAxisAlignment: isLeft
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        Text(
          teamName,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: teamColor,
          ),
          textAlign: isLeft ? TextAlign.left : TextAlign.right,
        ),
        if (!match.isUpcoming) ...[
          const SizedBox(height: 4),
          Text(
            score.toString(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: teamColor,
            ),
          ),
        ],
      ],
    );
  }
}
