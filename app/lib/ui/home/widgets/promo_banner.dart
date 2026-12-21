import 'package:material_ui/material_ui.dart';

import '../../../common/theme/app_dimens.dart';
import '../../../common/theme/app_responsive.dart';
import '../../../common/theme/theme/theme_context_extension.dart';

class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final bool isMobile = Responsive.isMobile(context);
    return Container(
      height: isMobile ? 184 : 208,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimens.heroBorderRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[theme.heroStart, theme.heroEnd],
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: theme.heroStart.withValues(alpha: 0.35),
            blurRadius: 32,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Dimens.heroBorderRadius),
        child: Stack(
          children: <Widget>[
            Positioned(
              right: -40,
              top: -50,
              child: _Ring(size: 220, alpha: 0.10),
            ),
            Positioned(
              right: 70,
              bottom: -70,
              child: _Ring(size: 160, alpha: 0.08),
            ),
            Positioned(
              right: isMobile ? 18 : 56,
              top: 0,
              bottom: 0,
              child: Icon(
                Icons.local_mall_rounded,
                size: isMobile ? 92 : 128,
                color: Colors.white.withValues(alpha: 0.22),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(isMobile ? 22 : 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: const Text(
                      'NEW SEASON',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Picks for every\ncorner of your life',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 23 : 30,
                      height: 1.15,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tech, home, style and more, all in one place.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.85),
                      fontSize: isMobile ? 13 : 15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.size, required this.alpha});

  final double size;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: alpha),
      ),
    );
  }
}
