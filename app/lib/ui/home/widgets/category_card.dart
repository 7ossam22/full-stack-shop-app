import 'package:material_ui/material_ui.dart';

import '../../../common/theme/app_dimens.dart';
import '../../../common/theme/theme/theme_context_extension.dart';

class CategoryCard extends StatefulWidget {
  const CategoryCard({
    super.key,
    required this.label,
    required this.caption,
    required this.icon,
    required this.accent,
    required this.selected,
    required this.onTap,
  });

  static const double width = 132;

  final String label;
  final String caption;
  final IconData icon;
  final Color accent;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<CategoryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final bool selected = widget.selected;
    final Color accent = widget.accent;
    return Semantics(
      button: true,
      selected: selected,
      label: widget.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: _hovered && !selected ? 1.04 : 1,
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              width: CategoryCard.width,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: selected ? accent : theme.surface,
                borderRadius: BorderRadius.circular(Dimens.cardBorderRadius),
                border: Border.all(color: selected ? accent : theme.border),
                boxShadow: <BoxShadow>[
                  if (selected)
                    BoxShadow(
                      color: accent.withValues(alpha: 0.35),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected
                          ? Colors.white.withValues(alpha: 0.22)
                          : accent.withValues(alpha: 0.12),
                    ),
                    child: Icon(
                      widget.icon,
                      size: 20,
                      color: selected ? Colors.white : accent,
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        widget.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: selected ? Colors.white : theme.textHeading,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.caption,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: selected
                              ? Colors.white.withValues(alpha: 0.8)
                              : theme.textMuted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
