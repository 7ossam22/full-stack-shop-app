import 'package:material_ui/material_ui.dart';

import 'theme.dart';

extension ThemeContextX on BuildContext {
  /// Shortcut to the app's [MainTheme] extension registered on [ThemeData].
  MainTheme get theme =>
      Theme.of(this).extension<MainTheme>() ?? MainTheme.light;
}
