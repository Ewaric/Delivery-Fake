import 'package:flutter/material.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'core/injections.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Delivery Fake',
      theme: ThemeData(primarySwatch: Colors.green),
      home: LoginPage(controller: sl()),
    );
  }
}
