import 'package:flutter/material.dart';
import 'src/app_widget.dart';
import 'src/core/injections.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initInjections();
  runApp(const AppWidget());
}
