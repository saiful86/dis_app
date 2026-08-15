
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:dis_mobile/app/main/app_vm.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/app/routes/router.dart';
import 'package:dis_mobile/generated/l10n.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();

class App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
 /*   SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Platform.isAndroid ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarDividerColor: Colors.grey,
      systemNavigationBarIconBrightness: Brightness.dark,
    ));*/

    return MaterialApp(
        navigatorObservers: [routeObserver],
        // Bengali is the primary language for this app's users, so it drives
        // the screen reader's default voice and the Bengali strings that
        // GlobalMaterialLocalizations supplies for built-in widgets (date
        // pickers, dialog buttons). The forms themselves stay bilingual; this
        // does not change any text on screen.
        //
        // Mixed-script labels do not rely on this alone - see
        // ScriptLocale.attribute, which tags each run so Bengali is spoken in a
        // Bengali voice even if this locale is later made user-switchable.
        locale: const Locale('bn', 'BD'),
        supportedLocales: const [
          Locale('bn', 'BD'),
          Locale('bn'),
          Locale('en', 'US'),
          Locale('en', 'GB'),
        ],
        localizationsDelegates: [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
       // supportedLocales: S.delegate.supportedLocales,
        onGenerateTitle: (context) => S.of(context).appName,
        debugShowCheckedModeBanner: false,
        theme: Provider.of<AppVM>(context).theme,
        initialRoute: RoutePaths.Splash,
        onGenerateRoute: AppRouter.generateRoute);
  }
}
