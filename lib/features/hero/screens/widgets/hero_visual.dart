import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../commons/widgets/misc/background_glow.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../data/hero_data.dart';
import '../../models/hero_badge_model.dart';

/// Illustration of a phone connected to health devices, with gently
/// floating feature cards around it.
class HeroVisual extends StatefulWidget {
  const HeroVisual({super.key, this.size = 480});

  final double size;

  @override
  State<HeroVisual> createState() => _HeroVisualState();
}

class _HeroVisualState extends State<HeroVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..repeat();

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final cards = HeroData.floatingCards;
    final positions = <Offset>[
      Offset(-s * 0.04, s * 0.14),
      Offset(s * 0.62, s * 0.04),
      Offset(s * 0.56, s * 0.80),
    ];

    return SizedBox(
      width: s,
      height: s,
      child: AnimatedBuilder(
        animation: _float,
        builder: (context, _) {
          final t = _float.value * 2 * math.pi;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: s * 0.1,
                top: s * 0.1,
                child: BackgroundGlow(
                  color: context.appColors.glow,
                  size: s * 0.8,
                ),
              ),
              Positioned.fill(
                child: Transform.translate(
                  offset: Offset(0, math.sin(t) * 6),
                  child: SvgPicture.asset(
                    MyImages.heroIllustration,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              for (var i = 0; i < cards.length; i++)
                Positioned(
                  left: positions[i].dx,
                  top: positions[i].dy + math.sin(t + i * 2.1) * 8,
                  child: _FloatingCard(card: cards[i]),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _FloatingCard extends StatelessWidget {
  const _FloatingCard({required this.card});

  final HeroBadgeModel card;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: colors.card.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(ASizes.radiusMd),
        border: Border.all(color: colors.border),
        boxShadow: [
          BoxShadow(
            color: MyColors.black.withValues(
              alpha: context.isDark ? 0.35 : 0.08,
            ),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: card.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(card.icon, size: 16, color: card.color),
          ),
          const SizedBox(width: 10),
          Text(card.label, style: context.text.labelMedium),
        ],
      ),
    );
  }
}
