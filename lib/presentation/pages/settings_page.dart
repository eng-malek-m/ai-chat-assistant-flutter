import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_theme.dart';
import '../blocs/chat/chat_bloc.dart';
import '../blocs/chat/chat_event.dart';
import '../blocs/chat/chat_state.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late TextEditingController _apiKeyController;
  bool _isApiKeyVisible = false;

  @override
  void initState() {
    super.initState();
    final state = context.read<ChatBloc>().state;
    _apiKeyController = TextEditingController(text: state.apiKey ?? '');
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatBloc, ChatState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Settings'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // API Key Section
              _buildSectionHeader('API Configuration'),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'OpenAI API Key',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Enter your OpenAI API key to enable AI chat functionality.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _apiKeyController,
                        obscureText: !_isApiKeyVisible,
                        decoration: InputDecoration(
                          hintText: 'sk-...',
                          prefixIcon: const Icon(Icons.key),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _isApiKeyVisible
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _isApiKeyVisible = !_isApiKeyVisible;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            context.read<ChatBloc>().add(
                              UpdateApiKeyEvent(apiKey: _apiKeyController.text.trim()),
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('API Key saved!')),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primaryColor,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Save API Key'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Model Selection
              _buildSectionHeader('Model Selection'),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    RadioListTile<String>(
                      title: const Text('GPT-3.5 Turbo'),
                      subtitle: const Text('Fast and cost-effective'),
                      value: 'gpt-3.5-turbo',
                      groupValue: state.model,
                      onChanged: (value) {
                        if (value != null) {
                          context.read<ChatBloc>().add(
                            UpdateModelEvent(model: value),
                          );
                        }
                      },
                    ),
                    const Divider(height: 1),
                    RadioListTile<String>(
                      title: const Text('GPT-4'),
                      subtitle: const Text('More capable, higher quality'),
                      value: 'gpt-4',
                      groupValue: state.model,
                      onChanged: (value) {
                        if (value != null) {
                          context.read<ChatBloc>().add(
                            UpdateModelEvent(model: value),
                          );
                        }
                      },
                    ),
                    const Divider(height: 1),
                    RadioListTile<String>(
                      title: const Text('GPT-4 Turbo'),
                      subtitle: const Text('Latest GPT-4 with vision'),
                      value: 'gpt-4-turbo-preview',
                      groupValue: state.model,
                      onChanged: (value) {
                        if (value != null) {
                          context.read<ChatBloc>().add(
                            UpdateModelEvent(model: value),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Theme Section
              _buildSectionHeader('Appearance'),
              const SizedBox(height: 12),
              Card(
                child: SwitchListTile(
                  title: const Text('Dark Mode'),
                  subtitle: Text(
                    state.isDarkMode ? 'Dark theme enabled' : 'Light theme enabled',
                  ),
                  value: state.isDarkMode,
                  onChanged: (_) {
                    context.read<ChatBloc>().add(const ToggleThemeEvent());
                  },
                  secondary: Icon(
                    state.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // About Section
              _buildSectionHeader('About'),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI Chat Assistant',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Version 1.0.0',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'A modern AI-powered chat application built with Flutter. Perfect for your LinkedIn portfolio!',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Icon(Icons.code, size: 16, color: AppTheme.primaryColor),
                          const SizedBox(width: 8),
                          Text(
                            'Built with Flutter & BLoC',
                            style: TextStyle(
                              color: AppTheme.primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppTheme.primaryColor,
        letterSpacing: 0.5,
      ),
    );
  }
}
