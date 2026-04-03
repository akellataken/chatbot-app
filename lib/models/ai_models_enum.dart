import 'package:flutter/material.dart';

enum AiModel {
  gemini31pro(
    displayName: 'Gemini 3.1 Pro',
    apiName: 'google/gemini-3.1-pro',
    icon: Icons.auto_awesome,
  ),
  gpt54(
    displayName: 'GPT-5.4',
    apiName: 'openai/gpt-5.4',
    icon: Icons.bolt,
  ),
  claude46sonnet(
    displayName: 'Claude 4.6 Sonnet',
    apiName: 'anthropic/claude-4.6-sonnet',
    icon: Icons.psychology,
  );

  final String displayName;
  final String apiName;
  final IconData icon;

  const AiModel({
    required this.displayName,
    required this.apiName,
    required this.icon,
  });
}
