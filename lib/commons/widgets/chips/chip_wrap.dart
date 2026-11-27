import 'package:flutter/material.dart';

/// Wraps chips onto multiple lines.
///
/// Gaps are applied as padding on each child rather than via Wrap's
/// `spacing`/`runSpacing`, because Wrap's intrinsic-height calculation
/// ignores spacing. Inside equal-height grids (IntrinsicHeight) that made
/// cards measure one line short and clip their bottom content.
///
/// Note: each chip carries a trailing [gap] below it, so the block is
/// [gap] taller than its visible chips.
class ChipWrap extends StatelessWidget {
  const ChipWrap({super.key, required this.children, this.gap = 8});

  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        for (final child in children)
          Padding(
            padding: EdgeInsets.only(right: gap, bottom: gap),
            child: child,
          ),
      ],
    );
  }
}
