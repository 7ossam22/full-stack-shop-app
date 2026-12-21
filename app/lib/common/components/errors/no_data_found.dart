import 'package:material_ui/material_ui.dart';
import 'package:shop/common/theme/app_dimens.dart';
import 'package:shop/common/theme/theme/theme_context_extension.dart';

/// An empty or failed state: an icon, a line of explanation and, optionally,
/// a button to try again.
class NoDataFound extends StatelessWidget {
  const NoDataFound({
    super.key,
    required this.title,
    this.message,
    this.icon = Icons.inventory_2_outlined,
    this.onRetry,
  });

  final String title;
  final String? message;
  final IconData icon;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: theme.primarySoft,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 32, color: theme.primary),
          ),
          Dimens.kMediumVerticalSpace,
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: theme.textHeading,
            ),
          ),
          if (message != null) ...<Widget>[
            Dimens.tinyVerticalSpace,
            Text(
              message!,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: theme.textMuted),
            ),
          ],
          if (onRetry != null) ...<Widget>[
            Dimens.kMediumVerticalSpace,
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try again'),
              style: FilledButton.styleFrom(
                backgroundColor: theme.primary,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
