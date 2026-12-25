import 'package:church_user/core/theme/app_sizes.dart';
import 'package:material_ui/material_ui.dart';

/// A grid whose cards grow vertically with their content.
class ResponsiveCardGrid extends StatelessWidget {
  const ResponsiveCardGrid({
    super.key,
    required this.children,
    this.compact = false,
  });

  final List<Widget> children;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final gap = compact ? AppSizes.marginSM : AppSizes.marginMD;
    final minWidth = MediaQuery.textScalerOf(context)
        .scale(AppSizes.minCardWidth);

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = ((constraints.maxWidth + gap) / (minWidth + gap))
            .floor()
            .clamp(1, 2);
        final cardWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final child in children)
              SizedBox(width: cardWidth, child: child),
          ],
        );
      },
    );
  }
}
