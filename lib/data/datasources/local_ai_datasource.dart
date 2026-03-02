import 'dart:math';

class LocalAIDataSource {
  final Random _random = Random();

  // Knowledge base for responses
  final Map<String, List<String>> _responses = {
    'greeting': [
      'Hello! How can I help you today?',
      'Hi there! What can I assist you with?',
      'Hey! Nice to see you. What would you like to talk about?',
      'Hello! I am here to help. What is on your mind?',
    ],
    'how_are_you': [
      'I am doing great, thank you for asking! How can I assist you?',
      'I am doing well! Ready to help with whatever you need.',
      'Fantastic! How can I be of service today?',
    ],
    'help': [
      'I can help you with: Answering questions, Writing code snippets, Explaining concepts, Brainstorming ideas, And much more! Just ask me anything!',
      'I am here to help! You can ask me about: Programming and code, Ideas and brainstorming, Learning new things, General conversations. What would you like to explore?',
    ],
    'thanks': [
      'You are welcome! Happy to help!',
      'No problem! Feel free to ask more questions.',
      'Glad I could help! Let me know if you need anything else.',
    ],
    'bye': [
      'Goodbye! It was nice talking with you!',
      'Bye! Come back anytime you need help!',
      'Take care! See you next time!',
    ],
    'code': [
      'Here is a simple Flutter counter example using Dart. You can create a StatefulWidget with an integer counter and increment it when a button is pressed. Would you like me to show you the full code?',
      'Sure! Here is a basic Dart function to add two numbers: int add(int a, int b) { return a + b; }. You can call it like add(5, 3) to get 8.',
      'Flutter uses widgets for everything. A basic counter app has a StatefulWidget with a counter variable and setState to update the UI when the value changes.',
    ],
    'flutter': [
      'Flutter is a UI toolkit by Google for building beautiful apps from a single codebase. Key features: Cross-platform (iOS, Android, Web, Desktop), Hot Reload for fast development, Rich widget library, Dart programming language. Would you like to learn more?',
      'Flutter is amazing! Here are the basics: Widgets - Everything is a widget, Hot Reload - See changes instantly, Single Codebase - Write once, deploy everywhere. To get started: flutter create my_app then flutter run.',
    ],
    'what_is_ai': [
      'AI stands for Artificial Intelligence. It is a branch of computer science that aims to create intelligent machines that can think, learn, and solve problems like humans do. Modern AI uses machine learning and neural networks to achieve amazing results!',
      'Artificial Intelligence (AI) is the simulation of human intelligence in machines. It includes tasks like speech recognition, problem-solving, learning, and planning. AI is everywhere - from voice assistants to recommendation systems!',
    ],
    'who_are_you': [
      'I am an AI Chat Assistant! I am a Flutter app powered by local AI. I can chat with you, answer questions, help with coding, and more!',
      'I am your friendly AI assistant! I was built with Flutter and work completely offline without needing any API key. Ask me anything!',
    ],
    'default': [
      'That is an interesting question! Let me think about it. Unfortunately, I am a local demo version, so my knowledge is limited. But I can still help with basic programming questions! Try asking me about: Flutter, Dart, coding, or say "help" to see what I can do.',
      'Great question! While I am running in demo mode without an API, I can still assist with many topics! Try asking about: Flutter and Dart programming, Code examples, General knowledge. What would you like to explore?',
      'I appreciate your curiosity! As a local AI assistant, I work without needing an API key. I can help with: Programming questions, Flutter and Dart basics, Code snippets, General guidance. What would you like to learn about?',
    ],
  };

  String _getResponseType(String message) {
    final lowerMessage = message.toLowerCase();

    if (lowerMessage.contains('hello') ||
        lowerMessage.contains('hi') ||
        lowerMessage.contains('hey') ||
        lowerMessage.contains('good morning') ||
        lowerMessage.contains('good evening')) {
      return 'greeting';
    }

    if (lowerMessage.contains('how are you') ||
        lowerMessage.contains('how do you do')) {
      return 'how_are_you';
    }

    if (lowerMessage.contains('help') ||
        lowerMessage.contains('what can you do')) {
      return 'help';
    }

    if (lowerMessage.contains('thank') ||
        lowerMessage.contains('thanks')) {
      return 'thanks';
    }

    if (lowerMessage.contains('bye') ||
        lowerMessage.contains('goodbye') ||
        lowerMessage.contains('see you')) {
      return 'bye';
    }

    if (lowerMessage.contains('flutter') ||
        lowerMessage.contains('dart') ||
        lowerMessage.contains('mobile app')) {
      return 'flutter';
    }

    if (lowerMessage.contains('code') ||
        lowerMessage.contains('programming') ||
        lowerMessage.contains('function') ||
        lowerMessage.contains('how to') ||
        lowerMessage.contains('write')) {
      return 'code';
    }

    if (lowerMessage.contains('what is ai') ||
        lowerMessage.contains('what is artificial')) {
      return 'what_is_ai';
    }

    if (lowerMessage.contains('who are you') ||
        lowerMessage.contains('what are you')) {
      return 'who_are_you';
    }

    return 'default';
  }

  Future<String> getResponse(String message) async {
    // Simulate thinking delay
    await Future.delayed(Duration(milliseconds: 500 + _random.nextInt(1000)));

    final responseType = _getResponseType(message);
    final responses = _responses[responseType] ?? _responses['default']!;
    return responses[_random.nextInt(responses.length)];
  }
}
