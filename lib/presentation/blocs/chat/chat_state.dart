import 'package:equatable/equatable.dart';
import '../../../domain/entities/message.dart';

enum ChatStatus { initial, loading, loaded, sending, success, error }

class ChatState extends Equatable {
  final ChatStatus status;
  final List<Message> messages;
  final String? errorMessage;
  final String? apiKey;
  final String model;
  final bool isDarkMode;
  final bool isTyping;

  const ChatState({
    this.status = ChatStatus.initial,
    this.messages = const [],
    this.errorMessage,
    this.apiKey,
    this.model = 'gpt-3.5-turbo',
    this.isDarkMode = false,
    this.isTyping = false,
  });

  ChatState copyWith({
    ChatStatus? status,
    List<Message>? messages,
    String? errorMessage,
    String? apiKey,
    String? model,
    bool? isDarkMode,
    bool? isTyping,
  }) {
    return ChatState(
      status: status ?? this.status,
      messages: messages ?? this.messages,
      errorMessage: errorMessage ?? this.errorMessage,
      apiKey: apiKey ?? this.apiKey,
      model: model ?? this.model,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      isTyping: isTyping ?? this.isTyping,
    );
  }

  @override
  List<Object?> get props => [
        status,
        messages,
        errorMessage,
        apiKey,
        model,
        isDarkMode,
        isTyping,
      ];
}
