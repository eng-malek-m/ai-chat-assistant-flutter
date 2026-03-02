import '../../domain/entities/message.dart';

class ChatModel {
  final String model;
  final List<Map<String, String>> messages;
  final int maxTokens;
  final double temperature;
  final bool stream;

  ChatModel({
    required this.model,
    required this.messages,
    this.maxTokens = 2000,
    this.temperature = 0.7,
    this.stream = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'model': model,
      'messages': messages,
      'max_tokens': maxTokens,
      'temperature': temperature,
      'stream': stream,
    };
  }

  factory ChatModel.fromMessages(List<Message> messages, String model) {
    return ChatModel(
      model: model,
      messages: messages.map((m) => {
        'role': m.type == MessageType.user ? 'user' : 'assistant',
        'content': m.content,
      }).toList(),
    );
  }
}

class ChatResponseModel {
  final String id;
  final String object;
  final int created;
  final String model;
  final List<Choice> choices;
  final Usage usage;

  ChatResponseModel({
    required this.id,
    required this.object,
    required this.created,
    required this.model,
    required this.choices,
    required this.usage,
  });

  factory ChatResponseModel.fromJson(Map<String, dynamic> json) {
    return ChatResponseModel(
      id: json['id'] as String,
      object: json['object'] as String,
      created: json['created'] as int,
      model: json['model'] as String,
      choices: (json['choices'] as List)
          .map((c) => Choice.fromJson(c as Map<String, dynamic>))
          .toList(),
      usage: Usage.fromJson(json['usage'] as Map<String, dynamic>),
    );
  }
}

class Choice {
  final int index;
  final MessageDelta delta;
  final String? finishReason;

  Choice({
    required this.index,
    required this.delta,
    this.finishReason,
  });

  factory Choice.fromJson(Map<String, dynamic> json) {
    return Choice(
      index: json['index'] as int,
      delta: MessageDelta.fromJson(json['delta'] as Map<String, dynamic>? ?? {}),
      finishReason: json['finish_reason'] as String?,
    );
  }
}

class MessageDelta {
  final String? content;
  final String? role;

  MessageDelta({this.content, this.role});

  factory MessageDelta.fromJson(Map<String, dynamic> json) {
    return MessageDelta(
      content: json['content'] as String?,
      role: json['role'] as String?,
    );
  }
}

class Usage {
  final int promptTokens;
  final int completionTokens;
  final int totalTokens;

  Usage({
    required this.promptTokens,
    required this.completionTokens,
    required this.totalTokens,
  });

  factory Usage.fromJson(Map<String, dynamic> json) {
    return Usage(
      promptTokens: json['prompt_tokens'] as int? ?? 0,
      completionTokens: json['completion_tokens'] as int? ?? 0,
      totalTokens: json['total_tokens'] as int? ?? 0,
    );
  }
}
