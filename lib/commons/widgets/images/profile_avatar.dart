import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/context_extensions.dart';

/// Profile photo inside a gradient ring. Falls back to initials when
/// [MyImages.hasProfilePhoto] is false or the image fails to load.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, this.size = 132});

  final double size;

  @override
  Widget build(BuildContext context) {
    final initials = Container(
      color: context.appColors.card,
      alignment: Alignment.center,
      child: Text(
        MyTexts.initials,
        style: context.text.displaySmall?.copyWith(
          fontSize: size * 0.32,
          foreground: Paint()
            ..shader = MyColors.brandGradient.createShader(
              Rect.fromLTWH(0, 0, size, size),
            ),
        ),
      ),
    );

    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: MyColors.brandGradient,
        boxShadow: [
          BoxShadow(
            color: MyColors.primary.withValues(alpha: 0.35),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipOval(
        child: MyImages.hasProfilePhoto
            ? Image.asset(
                MyImages.profilePhoto,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => initials,
              )
            : initials,
      ),
    );
  }
}
