import 'package:material_ui/material_ui.dart';

import '../../../common/components/loading/skeleton_box.dart';
import '../../../common/theme/theme/theme_context_extension.dart';

/// A product's photo: an asset for the stub's sample photos, a network image
/// for the API's, and a soft placeholder when there's none or it fails.
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final String? url = this.url;
    if (url == null || url.isEmpty) return const _Placeholder();
    if (url.startsWith('assets/')) {
      return Image.asset(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const _Placeholder(),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder:
          (BuildContext context, Widget child, ImageChunkEvent? progress) =>
              progress == null ? child : const SkeletonBox(radius: 0),
      errorBuilder: (_, _, _) => const _Placeholder(),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return ColoredBox(
      color: theme.surfaceMuted,
      child: Center(
        child: Icon(Icons.image_outlined, size: 36, color: theme.textMuted),
      ),
    );
  }
}
