import 'package:flutter/material.dart';

enum AiModel {
  gemini31pro(
    displayName: 'Gemini 3.1 Pro',
    apiName: 'google/gemini-3.1-pro',
    icon: Icons.auto_awesome,
  ),
  gemini20pro(
    displayName: 'Gemini 2.0 Pro',
    apiName: 'google/gemini-2.0-pro',
    icon: Icons.auto_awesome,
  ),
  gemini20flash(
    displayName: 'Gemini 2.0 Flash',
    apiName: 'google/gemini-2.0-flash',
    icon: Icons.auto_awesome,
  ),
  gemini15pro(
    displayName: 'Gemini 1.5 Pro',
    apiName: 'google/gemini-1.5-pro',
    icon: Icons.auto_awesome,
  ),
  gemini15flash(
    displayName: 'Gemini 1.5 Flash',
    apiName: 'google/gemini-1.5-flash',
    icon: Icons.auto_awesome,
  ),
  gemini35ultra(
    displayName: 'Gemini 3.5 Ultra (Exp)',
    apiName: 'google/gemini-3.5-ultra',
    icon: Icons.auto_awesome,
  ),
  gpt54(
    displayName: 'GPT-5.4',
    apiName: 'openai/gpt-5.4',
    icon: Icons.bolt,
  ),
  gpt5alpha(
    displayName: 'GPT-5 Alpha',
    apiName: 'openai/gpt-5-alpha',
    icon: Icons.bolt,
  ),
  gpt45ultra(
    displayName: 'GPT-4.5 Ultra',
    apiName: 'openai/gpt-4.5-ultra',
    icon: Icons.bolt,
  ),
  gpt4o(
    displayName: 'GPT-4o',
    apiName: 'openai/gpt-4o',
    icon: Icons.bolt,
  ),
  gpt4turbo(
    displayName: 'GPT-4 Turbo',
    apiName: 'openai/gpt-4-turbo',
    icon: Icons.bolt,
  ),
  gpt35turbo(
    displayName: 'GPT-3.5 Turbo',
    apiName: 'openai/gpt-3.5-turbo',
    icon: Icons.bolt,
  ),
  gpt4omini(
    displayName: 'GPT-4o mini',
    apiName: 'openai/gpt-4o-mini',
    icon: Icons.bolt,
  ),
  claude46sonnet(
    displayName: 'Claude 4.6 Sonnet',
    apiName: 'anthropic/claude-4.6-sonnet',
    icon: Icons.psychology,
  ),
  claude45opus(
    displayName: 'Claude 4.5 Opus',
    apiName: 'anthropic/claude-4.5-opus',
    icon: Icons.psychology,
  ),
  claude40haiku(
    displayName: 'Claude 4.0 Haiku',
    apiName: 'anthropic/claude-4.0-haiku',
    icon: Icons.psychology,
  ),
  claude35sonnetv2(
    displayName: 'Claude 3.5 Sonnet v2',
    apiName: 'anthropic/claude-3.5-sonnet-v2',
    icon: Icons.psychology,
  ),
  claude3opus(
    displayName: 'Claude 3 Opus',
    apiName: 'anthropic/claude-3-opus',
    icon: Icons.psychology,
  ),
  llama4400b(
    displayName: 'Llama 4.0 400B',
    apiName: 'meta/llama-4.0-400b',
    icon: Icons.smart_toy,
  ),
  llama31405b(
    displayName: 'Llama 3.1 405B',
    apiName: 'meta/llama-3.1-405b',
    icon: Icons.smart_toy,
  ),
  llama3170b(
    displayName: 'Llama 3.1 70B',
    apiName: 'meta/llama-3.1-70b',
    icon: Icons.smart_toy,
  ),
  mistralLarge3(
    displayName: 'Mistral Large 3',
    apiName: 'mistral/mistral-large-3',
    icon: Icons.blur_on,
  ),
  mixtral8x22b(
    displayName: 'Mixtral 8x22B',
    apiName: 'mistral/mixtral-8x22b',
    icon: Icons.blur_on,
  ),
  mistralSmall(
    displayName: 'Mistral Small',
    apiName: 'mistral/mistral-small',
    icon: Icons.blur_on,
  ),
  phi40(
    displayName: 'Phi-4.0',
    apiName: 'microsoft/phi-4.0',
    icon: Icons.memory,
  ),
  phi35moe(
    displayName: 'Phi-3.5 MoE',
    apiName: 'microsoft/phi-3.5-moe',
    icon: Icons.memory,
  ),
  qwen2572b(
    displayName: 'Qwen 2.5 72B',
    apiName: 'alibaba/qwen-2.5-72b',
    icon: Icons.cloud,
  ),
  qwenVlMax(
    displayName: 'Qwen-VL-Max',
    apiName: 'alibaba/qwen-vl-max',
    icon: Icons.cloud,
  ),
  commandRPlus(
    displayName: 'Command R+',
    apiName: 'cohere/command-r-plus',
    icon: Icons.terminal,
  ),
  deepseekV3(
    displayName: 'DeepSeek-V3',
    apiName: 'deepseek/deepseek-v3',
    icon: Icons.science,
  ),
  deepseekCoderV2(
    displayName: 'DeepSeek-Coder-V2',
    apiName: 'deepseek/deepseek-coder-v2',
    icon: Icons.code,
  ),
  grok2(
    displayName: 'Grok-2',
    apiName: 'xai/grok-2',
    icon: Icons.public,
  ),
  grok15(
    displayName: 'Grok-1.5',
    apiName: 'xai/grok-1.5',
    icon: Icons.public,
  ),
  perplexitySonarPro(
    displayName: 'Perplexity Sonar Pro',
    apiName: 'perplexity/sonar-pro',
    icon: Icons.search,
  ),
  dalle3(
    displayName: 'DALL-E 3',
    apiName: 'openai/dall-e-3',
    icon: Icons.image,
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
