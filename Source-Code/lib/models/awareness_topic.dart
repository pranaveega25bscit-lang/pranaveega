import 'package:material_ui/material_ui.dart';

class AwarenessTopic {
  const AwarenessTopic({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.summary,
    required this.keyPoints,
    required this.actionSteps,
    this.legalNote,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final IconData icon;
  final String summary;
  final List<String> keyPoints;
  final List<String> actionSteps;
  final String? legalNote;
}
