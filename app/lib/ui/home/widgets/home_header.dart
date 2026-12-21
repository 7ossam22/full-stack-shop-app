import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common/theme/theme/theme_context_extension.dart';
import '../../../config/env/env.dart';
import '../../../cubit/theme/theme_cubit.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Row(
      children: <Widget>[
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[theme.heroStart, theme.heroEnd],
            ),
          ),
          child: const Icon(
            Icons.shopping_bag_rounded,
            color: Colors.white,
            size: 24,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Welcome to ${Env.kAppName}',
                style: TextStyle(fontSize: 13, color: theme.textMuted),
              ),
              const SizedBox(height: 2),
              Text(
                'Discover something new',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  color: theme.textHeading,
                ),
              ),
            ],
          ),
        ),
        const _ThemeToggle(),
      ],
    );
  }
}

class _ThemeToggle extends StatelessWidget {
  const _ThemeToggle();

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Tooltip(
      message: isDark ? 'Light mode' : 'Dark mode',
      child: Material(
        color: theme.surface,
        shape: CircleBorder(side: BorderSide(color: theme.border)),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () => context.read<ThemeCubit>().toggleTheme(),
          child: SizedBox(
            width: 46,
            height: 46,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (Widget child, Animation<double> animation) =>
                  RotationTransition(
                    turns: Tween<double>(
                      begin: 0.75,
                      end: 1,
                    ).animate(animation),
                    child: FadeTransition(opacity: animation, child: child),
                  ),
              child: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                key: ValueKey<bool>(isDark),
                color: theme.textHeading,
                size: 21,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
