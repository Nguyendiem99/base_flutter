import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'config.dart';
import 'core/di/dependency_manager.dart';

Future<void> initialSetup(BaseConfig config) async {
  Future<void> startApp() async {
    WidgetsFlutterBinding.ensureInitialized();

    await DependencyManager.inject(config);

    if (kDebugMode) configForDebug();

    runApp(const App());
  }

  // Run app with catch error
  await runZonedGuarded(startApp, (error, stack) {});
}

void configForDebug() {
  debugRepaintRainbowEnabled = false;
}

class App extends StatelessWidget {
  const App({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Container(),
    );
  }
}
