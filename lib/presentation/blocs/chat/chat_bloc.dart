import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../data/repositories/chat_repository_impl.dart';
import '../../../domain/entities/message.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final ChatRepositoryImpl repository;
  final Uuid _uuid = const Uuid();

  ChatBloc({required this.repository}) : super(const ChatState()) {
    on<LoadMessagesEvent>(_onLoadMessages);
    on<SendMessageEvent>(_onSendMessage);
    on<ClearChatEvent>(_onClearChat);
    on<UpdateApiKeyEvent>(_onUpdateApiKey);
    on<UpdateModelEvent>(_onUpdateModel);
    on<ToggleThemeEvent>(_onToggleTheme);
  }

  Future<void> _onLoadMessages(
    LoadMessagesEvent event,
    Emitter<ChatState> emit,
  ) async {
    emit(state.copyWith(status: ChatStatus.loading));
    
    try {
      final messages = await repository.loadMessages();
      final apiKey = repository.getApiKey();
      final model = repository.getModel();
      final isDarkMode = repository.getThemeMode();
      
      emit(state.copyWith(
        status: ChatStatus.loaded,
        messages: messages,
        apiKey: apiKey,
        model: model,
        isDarkMode: isDarkMode,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: ChatStatus.error,
        errorMessage: e.toString(),
      ));
    }
  }

  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<ChatState> emit,
  ) async {
    if (event.message.trim().isEmpty) return;

    // Add user message
    final userMessage = Message(
      id: _uuid.v4(),
      content: event.message,
      type: MessageType.user,
      timestamp: DateTime.now(),
    );

    final updatedMessages = [...state.messages, userMessage];
    emit(state.copyWith(
      status: ChatStatus.sending,
      messages: updatedMessages,
      isTyping: true,
    ));

    try {
      // Get AI response - uses local AI when no API key
      final aiResponse = await repository.sendMessage(
        updatedMessages,
        state.model,
      );

      // Add AI message
      final aiMessage = Message(
        id: _uuid.v4(),
        content: aiResponse,
        type: MessageType.ai,
        timestamp: DateTime.now(),
      );

      final finalMessages = [...updatedMessages, aiMessage];
      
      // Save messages
      await repository.saveMessages(finalMessages);

      emit(state.copyWith(
        status: ChatStatus.success,
        messages: finalMessages,
        isTyping: false,
      ));
    } catch (e) {
      // Add error message
      final errorMessage = Message(
        id: _uuid.v4(),
        content: 'Error: ${e.toString()}',
        type: MessageType.error,
        timestamp: DateTime.now(),
      );

      final finalMessages = [...updatedMessages, errorMessage];
      await repository.saveMessages(finalMessages);

      emit(state.copyWith(
        status: ChatStatus.error,
        messages: finalMessages,
        errorMessage: e.toString(),
        isTyping: false,
      ));
    }
  }

  Future<void> _onClearChat(
    ClearChatEvent event,
    Emitter<ChatState> emit,
  ) async {
    await repository.clearMessages();
    emit(state.copyWith(
      status: ChatStatus.loaded,
      messages: [],
    ));
  }

  Future<void> _onUpdateApiKey(
    UpdateApiKeyEvent event,
    Emitter<ChatState> emit,
  ) async {
    await repository.saveApiKey(event.apiKey);
    emit(state.copyWith(apiKey: event.apiKey));
  }

  Future<void> _onUpdateModel(
    UpdateModelEvent event,
    Emitter<ChatState> emit,
  ) async {
    await repository.saveModel(event.model);
    emit(state.copyWith(model: event.model));
  }

  Future<void> _onToggleTheme(
    ToggleThemeEvent event,
    Emitter<ChatState> emit,
  ) async {
    final newTheme = !state.isDarkMode;
    await repository.saveThemeMode(newTheme);
    emit(state.copyWith(isDarkMode: newTheme));
  }
}
