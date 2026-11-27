import 'package:flutter/material.dart';

import '../../../utils/constants/sizes.dart';
import 'equal_height_row.dart';

/// Lays children out in a responsive grid with equal-width columns.
/// Every card in a row is stretched to the tallest card (see [EqualHeightRow]).
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.mobileColumns = 1,
    this.tabletColumns = 2,
    this.desktopColumns = 3,
    this.spacing = ASizes.lg,
    this.runSpacing = ASizes.lg,
  });

  final List<Widget> children;
  final int mobileColumns;
  final int tabletColumns;
  final int desktopColumns;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width < ASizes.mobileBreakpoint
            ? mobileColumns
            : width < ASizes.tabletBreakpoint - 80
            ? tabletColumns
            : desktopColumns;

        final rows = <Widget>[];
        for (var i = 0; i < children.length; i += columns) {
          rows.add(
            EqualHeightRow(
              columns: columns,
              spacing: spacing,
              children: children.sublist(
                i,
                (i + columns).clamp(0, children.length),
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var r = 0; r < rows.length; r++) ...[
              if (r > 0) SizedBox(height: runSpacing),
              rows[r],
            ],
          ],
        );
      },
    );
  }
}
