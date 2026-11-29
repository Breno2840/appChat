// Flutter 3.50.x marks the umbrella Material import as deprecated while
// the framework's Material replacement is still transitioning.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/secure_talk_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: SecureTalkApp(),
    ),
  );
}
