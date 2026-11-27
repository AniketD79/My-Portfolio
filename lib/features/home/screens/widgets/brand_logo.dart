import 'package:flutter/material.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/context_extensions.dart';

/// "AD" monogram + name, used in the nav bar and footer.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.showName = true, this.onTap});

  final bool showName;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: MyColors.brandGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                MyTexts.initials,
                style: context.text.titleMedium?.copyWith(
                  color: MyColors.white,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            if (showName) ...[
              const SizedBox(width: 12),
              Text(
                MyTexts.shortName,
                style: context.text.titleLarge?.copyWith(fontSize: 17),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
