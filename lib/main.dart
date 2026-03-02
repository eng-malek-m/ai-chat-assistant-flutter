import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'app.dart';
import 'data/datasources/chat_local_datasource.dart';
import 'data/datasources/chat_remote_datasource.dart';
import 'data/datasources/local_ai_datasource.dart';
import 'data/repositories/chat_repository_impl.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Initialize dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  final httpClient = http.Client();
  
  // Create data sources
  final localDataSource = ChatLocalDataSource(
    sharedPreferences: sharedPreferences,
  );
  
  // Create local AI data source (no API key needed)
  final localAIDataSource = LocalAIDataSource();
  
  // Create remote data source with API key from storage
  final remoteDataSource = ChatRemoteDataSource(
    client: httpClient,
    apiKey: localDataSource.getApiKey(),
  );
  
  // Create repository
  final repository = ChatRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
    localAIDataSource: localAIDataSource,
  );
  
  // Run app
  runApp(AIChatApp(repository: repository));
}
