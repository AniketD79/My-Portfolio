import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'commons/controller/theme_controller.dart';
import 'commons/widgets/effects/water_cursor_effect.dart';
import 'features/home/screens/home_screen.dart';
import 'utils/constants/text_strings.dart';
import 'utils/theme/theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = ThemeController.instance;
    return Obx(
      () => GetMaterialApp(
        title: '${MyTexts.shortName} • ${MyTexts.role}',
        debugShowCheckedModeBanner: false,
        theme: AAppTheme.lightTheme,
        darkTheme: AAppTheme.darkTheme,
        themeMode: themeController.themeMode.value,
        home: const HomeScreen(),
        // Watery cursor ripples above every route (incl. dialogs).
        builder: (context, child) =>
            WaterCursorEffect(child: child ?? const SizedBox.shrink()),
      ),
    );
  }
}
