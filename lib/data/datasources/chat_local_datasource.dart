import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/message.dart';

class ChatLocalDataSource {
  final SharedPreferences sharedPreferences;

  ChatLocalDataSource({required this.sharedPreferences});

  Future<void> saveMessages(List<Message> messages) async {
    final messagesJson = messages.map((m) => m.toJson()).toList();
    await sharedPreferences.setString(
      AppConstants.chatHistoryKey,
      jsonEncode(messagesJson),
    );
  }

  Future<List<Message>> loadMessages() async {
    final messagesString = sharedPreferences.getString(AppConstants.chatHistoryKey);
    if (messagesString == null) {
      return [];
    }
    final messagesList = jsonDecode(messagesString) as List;
    return messagesList
        .map((m) => Message.fromJson(m as Map<String, dynamic>))
        .toList();
  }

  Future<void> clearMessages() async {
    await sharedPreferences.remove(AppConstants.chatHistoryKey);
  }

  Future<void> saveApiKey(String apiKey) async {
    await sharedPreferences.setString(AppConstants.apiKeyStorageKey, apiKey);
  }

  String? getApiKey() {
    return sharedPreferences.getString(AppConstants.apiKeyStorageKey);
  }

  Future<void> saveModel(String model) async {
    await sharedPreferences.setString(AppConstants.modelKey, model);
  }

  String getModel() {
    return sharedPreferences.getString(AppConstants.modelKey) ?? 
           AppConstants.defaultModel;
  }

  Future<void> saveThemeMode(bool isDark) async {
    await sharedPreferences.setBool(AppConstants.themeKey, isDark);
  }

  bool getThemeMode() {
    return sharedPreferences.getBool(AppConstants.themeKey) ?? false;
  }
}
