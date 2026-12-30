import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/config/env/env.dart';
import 'package:shop/utils/dependency_injection/di.dart';
import 'package:shop/utils/router/router.dart';

import 'common/theme/theme/theme.dart';
import 'cubit/theme/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await registerDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ThemeCubit>(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (BuildContext context, ThemeMode themeMode) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: Env.kAppName,
            theme: _themeData(MainTheme.light, Brightness.light),
            darkTheme: _themeData(MainTheme.dark, Brightness.dark),
            themeMode: themeMode,
            routerConfig: AppRouter.router,
          );
        },
      ),
    );
  }

  static ThemeData _themeData(MainTheme theme, Brightness brightness) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: theme.primary,
        brightness: brightness,
      ),
      scaffoldBackgroundColor: theme.background,
      extensions: <ThemeExtension<dynamic>>[theme],
    );
  }
}
