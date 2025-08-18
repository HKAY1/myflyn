import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:myflyn/src/utilities/keys.dart';
import 'package:myflyn/src/utilities/navigation.dart';

import 'src/services/theme_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  Get.put(ThemeService());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeService.light,
      darkTheme: ThemeService.dark,
      themeMode: ThemeService.instance.themeMode,
      navigatorKey: Keys.navigatorKey,
      initialRoute: Navigation.splashScreen,
      getPages: Navigation.pages,
      debugShowCheckedModeBanner: false,
    );
  }
}
