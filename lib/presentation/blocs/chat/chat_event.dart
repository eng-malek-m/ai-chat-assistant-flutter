import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class LoadMessagesEvent extends ChatEvent {
  const LoadMessagesEvent();
}

class SendMessageEvent extends ChatEvent {
  final String message;

  const SendMessageEvent({required this.message});

  @override
  List<Object?> get props => [message];
}

class ClearChatEvent extends ChatEvent {
  const ClearChatEvent();
}

class UpdateApiKeyEvent extends ChatEvent {
  final String apiKey;

  const UpdateApiKeyEvent({required this.apiKey});

  @override
  List<Object?> get props => [apiKey];
}

class UpdateModelEvent extends ChatEvent {
  final String model;

  const UpdateModelEvent({required this.model});

  @override
  List<Object?> get props => [model];
}

class ToggleThemeEvent extends ChatEvent {
  const ToggleThemeEvent();
}
