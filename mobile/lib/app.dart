import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/services/app_controller.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_screen.dart';

class YallaKoranApp extends StatelessWidget {
  final AppController controller;
  const YallaKoranApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final locale = Locale(controller.lang);
        return MaterialApp(
          title: 'Yalla Koran',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          locale: locale,
          supportedLocales: const [
            Locale('ar'),
            Locale('fr'),
            Locale('en'),
          ],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: controller.initialized
              ? HomeScreen(controller: controller)
              : Scaffold(
                  backgroundColor: AppTheme.bgPrimary,
                  body: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.asset(
                            'assets/images/yalla_koran_logo.png',
                            width: 108,
                            height: 108,
                          ),
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Yalla Koran',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 18),
                        const CircularProgressIndicator(color: AppTheme.emerald),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
