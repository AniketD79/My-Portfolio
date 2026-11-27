import 'package:flutter/material.dart';

import '../../../../commons/widgets/cards/app_card.dart';
import '../../../../commons/widgets/texts/gradient_text.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../models/highlight_model.dart';

class StatCard extends StatelessWidget {
  const StatCard({super.key, required this.stat});

  final StatModel stat;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(ASizes.lg - 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GradientText(stat.value, style: context.text.displaySmall),
          const SizedBox(height: ASizes.xs),
          Text(stat.caption, style: context.text.bodySmall),
        ],
      ),
    );
  }
}
