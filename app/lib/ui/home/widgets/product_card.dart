import 'package:material_ui/material_ui.dart';

import '../../../common/theme/app_dimens.dart';
import '../../../common/theme/theme/theme.dart';
import '../../../common/theme/theme/theme_context_extension.dart';
import '../../../model/product/product_model.dart';
import '../../../utils/formatters/price_formatter.dart';
import 'category_visuals.dart';
import 'product_image.dart';

class ProductCard extends StatefulWidget {
  const ProductCard({super.key, required this.product, required this.visuals});

  final ProductModel product;
  final CategoryVisuals visuals;

  /// The photo's height as a share of the card's width.
  static const double _imageRatio = 0.86;

  /// The space under the photo: tags, name, description and price.
  static const double _infoHeight = 126;

  static double heightFor(double cardWidth) =>
      cardWidth * _imageRatio + _infoHeight;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final ProductModel product = widget.product;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        decoration: BoxDecoration(
          color: theme.surface,
          borderRadius: BorderRadius.circular(Dimens.cardBorderRadius),
          border: Border.all(color: theme.border),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: theme.shadow,
              blurRadius: _hovered ? 28 : 14,
              offset: Offset(0, _hovered ? 14 : 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(
                    Dimens.defaultBorderRadius,
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      AnimatedScale(
                        scale: _hovered ? 1.06 : 1,
                        duration: const Duration(milliseconds: 320),
                        curve: Curves.easeOutCubic,
                        child: ProductImage(url: product.imageUrl),
                      ),
                      Positioned(
                        top: 10,
                        left: 10,
                        child: _RatingPill(rating: product.rating),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: ProductCard._infoHeight,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _CategoryTags(
                      categoryIds: product.categoryIds,
                      visuals: widget.visuals,
                      theme: theme,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: theme.textHeading,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      product.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 12.5, color: theme.textMuted),
                    ),
                    const Spacer(),
                    Text(
                      PriceFormatter.format(product.price),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                        color: theme.textHeading,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RatingPill extends StatelessWidget {
  const _RatingPill({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(Icons.star_rounded, size: 14, color: context.theme.rating),
          const SizedBox(width: 3),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// The product's categories as small coloured tags: as many whole tags as
/// fit on one line, then "+N" for the rest.
class _CategoryTags extends StatelessWidget {
  const _CategoryTags({
    required this.categoryIds,
    required this.visuals,
    required this.theme,
  });

  final List<String> categoryIds;
  final CategoryVisuals visuals;
  final MainTheme theme;

  static const double _gap = 6;

  /// Room kept for a "+N" pill.
  static const double _moreWidth = 34;

  @override
  Widget build(BuildContext context) {
    final List<String> named = categoryIds
        .where((String id) => visuals.nameOf(id) != null)
        .toList(growable: false);
    final TextScaler scaler = MediaQuery.textScalerOf(context);
    final TextStyle base = DefaultTextStyle.of(context).style;
    return SizedBox(
      height: 22,
      // Measured again when a web font finishes loading, since the widths change.
      child: ListenableBuilder(
        listenable: PaintingBinding.instance.systemFonts,
        builder: (BuildContext context, _) => LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final int shown = _howManyFit(
              named,
              constraints.maxWidth,
              base,
              scaler,
            );
            final int extra = named.length - shown;
            return Row(
              children: <Widget>[
                for (int i = 0; i < shown; i++) ...<Widget>[
                  if (i > 0) const SizedBox(width: _gap),
                  // Measured to fit; only the last one may shrink, to absorb
                  // rounding (a Row splits spare room evenly between flexibles).
                  if (i == shown - 1)
                    Flexible(child: _tagFor(named[i]))
                  else
                    _tagFor(named[i]),
                ],
                if (extra > 0) ...<Widget>[
                  const SizedBox(width: _gap),
                  _Tag(label: '+$extra', color: theme.textMuted),
                ],
              ],
            );
          },
        ),
      ),
    );
  }

  _Tag _tagFor(String id) =>
      _Tag(label: visuals.nameOf(id)!, color: visuals.accentOf(theme, id));

  /// Always at least one, so a narrow card still says what it is.
  int _howManyFit(
    List<String> ids,
    double maxWidth,
    TextStyle base,
    TextScaler scaler,
  ) {
    double used = 0;
    for (int i = 0; i < ids.length; i++) {
      final double end =
          used +
          (i == 0 ? 0 : _gap) +
          _Tag.widthOf(visuals.nameOf(ids[i])!, base, scaler);
      final bool last = i == ids.length - 1;
      final double needed = last ? end : end + _gap + _moreWidth;
      if (needed > maxWidth) return i == 0 ? 1 : i;
      used = end;
    }
    return ids.length;
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.color});

  final String label;
  final Color color;

  static const double _horizontalPadding = 8;
  static const TextStyle _style = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w700,
  );

  /// Measured with the same font the tag is drawn in ([base] is the
  /// surrounding text style it inherits).
  static double widthOf(String label, TextStyle base, TextScaler scaler) {
    final TextPainter painter = TextPainter(
      text: TextSpan(text: label, style: base.merge(_style)),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    final double width = painter.width + _horizontalPadding * 2;
    painter.dispose();
    return width;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: _horizontalPadding,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: _style.copyWith(color: color),
      ),
    );
  }
}
