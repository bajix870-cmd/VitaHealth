import 'package:flutter/material.dart';

import 'app/app.dart';
import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppTheme.loadTheme();

  runApp(const VitaHealthApp());
}
