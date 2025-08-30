// import 'package:evently_c15_mon/config/theme/theme_manager.dart';
// import 'package:evently_c15_mon/core/prefs_manager/prefs_manager.dart';
// import 'package:evently_c15_mon/core/routes_manager.dart';
// import 'package:evently_c15_mon/l10n/app_localizations.dart';
// import 'package:evently_c15_mon/providers/config_provider.dart';
// import 'package:evently_c15_mon/providers/language_provider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import 'package:provider/provider.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await PrefsManager.init();
//   runApp(
//     MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (context) => ThemeProvider()),
//         ChangeNotifierProvider(create: (context) => LanguageProvider()),
//       ],
//       child: EventlyApp(),
//     ),
//   );
// }
//
// class EventlyApp extends StatelessWidget {
//   const EventlyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     var themeProvider = Provider.of<ThemeProvider>(context);
//     var langProvider = Provider.of<LanguageProvider>(context);
//     return ScreenUtilInit(
//       designSize: Size(393, 841),
//       minTextAdapt: true,
//       splitScreenMode: true,
//       builder:
//           (context, child) => MaterialApp(
//             debugShowCheckedModeBanner: false,
//             onGenerateRoute: RoutesManger.getRoute,
//             initialRoute: RoutesManger.mainLayout,
//             theme: ThemeManager.light,
//             darkTheme: ThemeManager.dark,
//             themeMode: PrefsManager.getTheme() ?? ThemeMode.light,
//             localizationsDelegates: [
//               AppLocalizations.delegate, // Add this line
//               GlobalMaterialLocalizations.delegate,
//               GlobalWidgetsLocalizations.delegate,
//               GlobalCupertinoLocalizations.delegate,
//             ],
//             supportedLocales: [Locale("en"), Locale("ar")],
//             locale: Locale(PrefsManager.getLanguage() ?? "en"),
//           ),
//     );
//   }
// }


import 'package:evently_c15_mon/config/theme/theme_manager.dart';
import 'package:evently_c15_mon/core/prefs_manager/prefs_manager.dart';
import 'package:evently_c15_mon/core/routes_manager.dart';
import 'package:evently_c15_mon/l10n/app_localizations.dart';
import 'package:evently_c15_mon/providers/config_provider.dart';
import 'package:evently_c15_mon/providers/language_provider.dart';
import 'package:evently_c15_mon/features/main_layout/manager/app_manager.dart'; // ✅ تأكد من الاستيراد الصحيح
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => LanguageProvider()),
        ChangeNotifierProvider(create: (context) => AppProvider()), // ✅ مهم!
      ],
      child: const EventlyApp(),
    ),
  );
}

class EventlyApp extends StatelessWidget {
  const EventlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    var langProvider = Provider.of<LanguageProvider>(context);

    return ScreenUtilInit(
      designSize: const Size(393, 841),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateRoute: RoutesManger.getRoute,
        initialRoute: RoutesManger.register,
        theme: ThemeManager.light,
        darkTheme: ThemeManager.dark,
        themeMode: PrefsManager.getTheme() ?? ThemeMode.light,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [Locale("en"), Locale("ar")],
        locale: Locale(PrefsManager.getLanguage() ?? "en"),
      ),
    );
  }
}
