import 'package:flutter/material.dart';

import 'app/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  const apiKey = String.fromEnvironment('CAT_API_KEY');
  if (apiKey.isEmpty) {
    debugPrint(
      'CAT_API_KEY is empty. Requests will work with a limited quota.',
    );
  }
  runApp(CatinderApp(apiKey: apiKey));
}
