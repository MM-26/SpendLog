import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:window_manager/window_manager.dart';
import 'app.dart';

late Process backendProcess;

Future<void> waitForApi() async {
  while (true) {
    try {
      final socket = await Socket.connect(
        '127.0.0.1',
        5000,
        timeout: const Duration(seconds: 1),
      );
      socket.destroy();
      return;
    } catch (_) {
      await Future.delayed(const Duration(milliseconds: 500));
    }
  }
}

class AppWindowListener extends WindowListener {
  @override
  void onWindowClose() async {
    backendProcess.kill();
  }
}

/// Flutter application entry point.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();
  windowManager.addListener(AppWindowListener());

  final backendDirectory = '${Directory.current.path}\\backend';
  final backendExePath = '$backendDirectory\\spendlog_api.exe';

  backendProcess = await Process.start(
    backendExePath,
    [],
    workingDirectory: backendDirectory,
  );

  await waitForApi();

  runApp(const ProviderScope(child: SpendLogApp()));
}
