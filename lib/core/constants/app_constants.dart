class AppConstants {
  AppConstants._();

  // API Configuration
  static const String openAIApiUrl = 'https://api.openai.com/v1/chat/completions';
  static const String defaultModel = 'gpt-3.5-turbo';
  static const int maxTokens = 2000;
  static const double temperature = 0.7;

  // Storage Keys
  static const String apiKeyStorageKey = 'openai_api_key';
  static const String chatHistoryKey = 'chat_history';
  static const String themeKey = 'theme_mode';
  static const String modelKey = 'selected_model';

  // UI Constants
  static const double borderRadius = 16.0;
  static const double messageBubbleRadius = 20.0;
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // System Prompt
  static const String systemPrompt = 'You are a helpful, friendly, and intelligent AI assistant. '
      'Your goal is to help users with their questions and tasks. '
      'Be concise, accurate, and provide helpful responses. '
      'If you do not know something, admit it honestly. '
      'Be polite and professional in your responses.';
}
