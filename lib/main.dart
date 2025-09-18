import 'package:connectlify/core/di/get_it_service.dart';
import 'package:connectlify/main_app.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  setupDependencies();
  
  runApp(const MainApp());
}
