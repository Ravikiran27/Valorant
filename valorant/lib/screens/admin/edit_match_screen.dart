import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../services/match_service.dart';

class EditMatchScreen extends StatefulWidget {
  final String matchId;

  const EditMatchScreen({super.key, required this.matchId});

  @override
  State<EditMatchScreen> createState() => _EditMatchScreenState();
}

class _EditMatchScreenState extends State<EditMatchScreen> {
  final _formKey = GlobalKey<FormState>();
  final _teamAController = TextEditingController();
  final _teamBController = TextEditingController();
  final _venueController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _teamAScoreController = TextEditingController();
  final _teamBScoreController = TextEditingController();
  final MatchService _matchService = MatchService();

  DateTime _selectedDateTime = DateTime.now();
  String _selectedStatus = 'upcoming';
  bool _isLoading = false;

  final List<String> _statusOptions = ['upcoming', 'live', 'completed'];

  @override
  void initState() {
    super.initState();
    _loadMatch();
  }

  @override
  void dispose() {
    _teamAController.dispose();
    _teamBController.dispose();
    _venueController.dispose();
    _descriptionController.dispose();
    _teamAScoreController.dispose();
    _teamBScoreController.dispose();
    super.dispose();
  }

  Future<void> _loadMatch() async {
    // Note: In a real implementation, you would load the match by ID from Firestore
    // For now, we'll show a placeholder implementation
    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _selectDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime.now().subtract(const Duration(days: 30)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
      );

      if (time != null) {
        setState(() {
          _selectedDateTime = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  Future<void> _updateMatch() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final updateData = <String, dynamic>{
        'teamA': _teamAController.text.trim(),
        'teamB': _teamBController.text.trim(),
        'venue': _venueController.text.trim(),
        'description': _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        'datetime': _selectedDateTime,
        'status': _selectedStatus,
      };

      // Add scores if match is live or completed
      if (_selectedStatus == 'live' || _selectedStatus == 'completed') {
        updateData['teamAScore'] =
            int.tryParse(_teamAScoreController.text) ?? 0;
        updateData['teamBScore'] =
            int.tryParse(_teamBScoreController.text) ?? 0;
      }

      await _matchService.updateMatch(widget.matchId, updateData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Match updated successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error updating match: ${e.toString()}'),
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
        title: const Text('Edit Match'),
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
              // Status dropdown
              DropdownButtonFormField<String>(
                value: _selectedStatus,
                decoration: const InputDecoration(
                  labelText: 'Match Status',
                  prefixIcon: Icon(Icons.flag),
                ),
                items: _statusOptions.map((status) {
                  return DropdownMenuItem(
                    value: status,
                    child: Text(status.toUpperCase()),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedStatus = value!;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Team A
              TextFormField(
                controller: _teamAController,
                decoration: const InputDecoration(
                  labelText: 'Team A',
                  prefixIcon: Icon(Icons.sports_soccer),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter Team A name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Team B
              TextFormField(
                controller: _teamBController,
                decoration: const InputDecoration(
                  labelText: 'Team B',
                  prefixIcon: Icon(Icons.sports_soccer),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter Team B name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Scores (only if live or completed)
              if (_selectedStatus == 'live' ||
                  _selectedStatus == 'completed') ...[
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _teamAScoreController,
                        decoration: const InputDecoration(
                          labelText: 'Team A Score',
                          prefixIcon: Icon(Icons.score),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter score';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Invalid number';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _teamBScoreController,
                        decoration: const InputDecoration(
                          labelText: 'Team B Score',
                          prefixIcon: Icon(Icons.score),
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter score';
                          }
                          if (int.tryParse(value) == null) {
                            return 'Invalid number';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],

              // Venue
              TextFormField(
                controller: _venueController,
                decoration: const InputDecoration(
                  labelText: 'Venue',
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter venue';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Date and Time
              Card(
                child: ListTile(
                  leading: const Icon(Icons.schedule),
                  title: const Text('Match Date & Time'),
                  subtitle: Text(
                    DateFormat(
                      'MMM dd, yyyy • HH:mm',
                    ).format(_selectedDateTime),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: _selectDateTime,
                ),
              ),
              const SizedBox(height: 16),

              // Description
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description (Optional)',
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 32),

              // Update button
              ElevatedButton(
                onPressed: _isLoading ? null : _updateMatch,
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
                    : const Text('Update Match'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
