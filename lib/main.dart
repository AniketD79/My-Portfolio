import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'app.dart';
import 'bindings/general_bindings.dart';
import 'services/firebase/firebase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();

  await FirebaseService.init();
  GeneralBindings().dependencies();

  runApp(const App());
}
