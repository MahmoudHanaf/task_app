import 'package:task_app/config/themes/themes.dart';
import 'package:task_app/presentation/cubit/home/home_screen_cubit.dart';
import 'package:task_app/presentation/cubit/home/home_screen_state.dart';

import 'package:flutter/material.dart';
import 'package:task_app/config/routes/app_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'depdency_injection.dart' as di;
import 'package:flutter_localizations/flutter_localizations.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //Features State Management
    return MultiBlocProvider(
      providers: [BlocProvider(create: (_) => di.sl<HomeScreenCubit>())],
      child: BlocProvider(
        create: (context) => HomeScreenCubit(),
        child: BlocBuilder<HomeScreenCubit, HomeScreenStates>(
          builder: (context, state) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              onGenerateRoute: AppRoutes.onGenerateRoute,
              initialRoute: Routes.home,
              //
              theme: ThemeManager.lightTheme,
              darkTheme: ThemeManager.darkTheme,

              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [Locale('ar')],
              locale: const Locale('ar'),
              // supportedLocales: const [Locale('en'), Locale('ar')],
              // localizationsDelegates: const [
              //   AppLocalizations.delegate,
              //   GlobalMaterialLocalizations.delegate,
              //   GlobalWidgetsLocalizations.delegate,
              //   GlobalCupertinoLocalizations.delegate
              // ],
              // localeResolutionCallback: (deviceLocale, supportedLocales) {
              //   for (var locale in supportedLocales) {
              //     if (deviceLocale != null &&
              //         deviceLocale.languageCode == locale.languageCode) {
              //       return deviceLocale;
              //     }
              //   }

              //   return supportedLocales.first;
              // },
              ///
              // supportedLocales: AppLocalizationsSetup.supportedLocales,
              // localeResolutionCallback:
              //     AppLocalizationsSetup.localeResolutionCallback,
              // localizationsDelegates: AppLocalizationsSetup.localizationsDelegates,
            );
          },
        ),
      ),
    );
  }
}
