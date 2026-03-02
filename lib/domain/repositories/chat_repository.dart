import '../entities/message.dart';

abstract class ChatRepository {
  Future<String> sendMessage(List<Message> messages, String model);
  Future<void> saveMessages(List<Message> messages);
  Future<List<Message>> loadMessages();
  Future<void> clearMessages();
}
