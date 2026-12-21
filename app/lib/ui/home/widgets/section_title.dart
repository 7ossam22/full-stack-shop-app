import 'package:material_ui/material_ui.dart';

import '../../../common/theme/theme/theme_context_extension.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            layoutBuilder: (Widget? current, List<Widget> previous) => Stack(
              alignment: Alignment.centerLeft,
              children: <Widget>[...previous, ?current],
            ),
            child: Text(
              title,
              key: ValueKey<String>(title),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
                color: context.theme.textHeading,
              ),
            ),
          ),
        ),
        ?trailing,
      ],
    );
  }
}
