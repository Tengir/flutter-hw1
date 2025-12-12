import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

import '../controllers/breeds_controller.dart';
import '../controllers/tinder_controller.dart';
import '../screens/home_screen.dart';
import '../services/cat_api_service.dart';
import '../services/likes_storage.dart';
import 'app_theme.dart';

class CatinderApp extends StatefulWidget {
  const CatinderApp({super.key, required this.apiKey});

  final String apiKey;

  @override
  State<CatinderApp> createState() => _CatinderAppState();
}

class _CatinderAppState extends State<CatinderApp> {
  late final http.Client _client;
  late final CatApiService _apiService;
  late final LikesStorage _likesStorage;

  @override
  void initState() {
    super.initState();
    _client = http.Client();
    _apiService = CatApiService(client: _client, apiKey: widget.apiKey);
    _likesStorage = LikesStorage();
  }

  @override
  void dispose() {
    _client.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<CatApiService>.value(value: _apiService),
        ChangeNotifierProvider(
          create: (_) => TinderController(
            apiService: _apiService,
            likesStorage: _likesStorage,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => BreedsController(apiService: _apiService),
        ),
      ],
      child: MaterialApp(
        title: 'Кототиндер',
        theme: buildAppTheme(),
        debugShowCheckedModeBanner: false,
        home: const HomeScreen(),
      ),
    );
  }
}
