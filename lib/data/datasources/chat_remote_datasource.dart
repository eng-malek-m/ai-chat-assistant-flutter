import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/app_constants.dart';
import '../models/chat_model.dart';

class ChatRemoteDataSource {
  final http.Client client;
  final String? apiKey;

  ChatRemoteDataSource({
    required this.client,
    this.apiKey,
  });

  Future<String> sendMessage(List<Map<String, String>> messages, String model) async {
    final chatModel = ChatModel(
      model: model,
      messages: messages,
      maxTokens: AppConstants.maxTokens,
      temperature: AppConstants.temperature,
      stream: false,
    );

    final response = await client.post(
      Uri.parse(AppConstants.openAIApiUrl),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $apiKey',
      },
      body: jsonEncode(chatModel.toJson()),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final chatResponse = ChatResponseModel.fromJson(data);
      return chatResponse.choices.first.delta.content ?? '';
    } else {
      final error = jsonDecode(response.body) as Map<String, dynamic>;
      throw Exception(error['error']?['message'] ?? 'Failed to get response from AI');
    }
  }
}
