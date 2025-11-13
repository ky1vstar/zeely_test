import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:zeely_test/core/di/root_binding.dart';
import 'package:zeely_test/generated/app_localizations.dart';
import 'package:zeely_test/presentation/app/theme/theme.dart';
import 'package:zeely_test/presentation/pages/avatars/avatars_screen.dart';
import 'package:zeely_test/presentation/pages/avatars/controller/avatars_controller.dart';
import 'package:zeely_test/presentation/pages/home/home_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: AppTheme.light,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      initialBinding: RootBinding(),
      getPages: [
        GetPage(name: "/", page: () => const HomeScreen()),
        GetPage(
          name: "/avatars",
          page: () => const AvatarsScreen(),
          binding: BindingsBuilder(() {
            Get.lazyPut<AvatarsController>(() => AvatarsController());
          }),
        ),
      ],
    );
  }
}
