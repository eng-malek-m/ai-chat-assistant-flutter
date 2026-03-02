import '../../domain/entities/message.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_datasource.dart';
import '../datasources/chat_local_datasource.dart';
import '../datasources/local_ai_datasource.dart';

class ChatRepositoryImpl implements ChatRepository {
  final ChatRemoteDataSource remoteDataSource;
  final ChatLocalDataSource localDataSource;
  final LocalAIDataSource localAIDataSource;

  ChatRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.localAIDataSource,
  });

  @override
  Future<String> sendMessage(List<Message> messages, String model) async {
    // Check if API key exists
    final apiKey = localDataSource.getApiKey();
    
    if (apiKey == null || apiKey.isEmpty) {
      // Use local AI when no API key is set
      final lastMessage = messages.last.content;
      return await localAIDataSource.getResponse(lastMessage);
    }
    
    // Use OpenAI API when API key is available
    final messageMaps = messages.map((m) => {
      'role': m.type == MessageType.user ? 'user' : 'assistant',
      'content': m.content,
    }).toList();
    
    return await remoteDataSource.sendMessage(messageMaps, model);
  }

  @override
  Future<void> saveMessages(List<Message> messages) async {
    await localDataSource.saveMessages(messages);
  }

  @override
  Future<List<Message>> loadMessages() async {
    return await localDataSource.loadMessages();
  }

  @override
  Future<void> clearMessages() async {
    await localDataSource.clearMessages();
  }

  String? getApiKey() {
    return localDataSource.getApiKey();
  }

  Future<void> saveApiKey(String apiKey) async {
    await localDataSource.saveApiKey(apiKey);
  }

  String getModel() {
    return localDataSource.getModel();
  }

  Future<void> saveModel(String model) async {
    await localDataSource.saveModel(model);
  }

  bool getThemeMode() {
    return localDataSource.getThemeMode();
  }

  Future<void> saveThemeMode(bool isDark) async {
    await localDataSource.saveThemeMode(isDark);
  }
}
