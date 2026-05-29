import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';

late Process backendProcess;

/// Flutter application entry point.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final backendDirectory =
      '${Directory.current.path}\\backend';
  final backendExePath =
      '$backendDirectory\\spendlog_api.exe';

  backendProcess =
      await Process.start(
    backendExePath,
    [],
    workingDirectory:
        backendDirectory,
  );

  runApp(
    const ProviderScope(
      child: SpendLogApp(),
    ),
  );

  ProcessSignal.sigint.watch().listen((_) async {
    backendProcess.kill();
    exit(0);
  });
}