import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../../utils/constants/sizes.dart';
import '../../../utils/constants/text_strings.dart';
import '../../../utils/helpers/url_helper.dart';
import 'circle_icon_button.dart';

/// Email / LinkedIn / GitHub / phone buttons. Links left empty in
/// [MyTexts] are hidden automatically.
class SocialLinksRow extends StatelessWidget {
  const SocialLinksRow({super.key, this.size = 44, this.showPhone = false});

  final double size;
  final bool showPhone;

  @override
  Widget build(BuildContext context) {
    final buttons = <Widget>[
      CircleIconButton(
        size: size,
        tooltip: MyTexts.email,
        icon: const FaIcon(FontAwesomeIcons.solidEnvelope),
        onPressed: () => UrlHelper.email(MyTexts.email),
      ),
      if (MyTexts.linkedInUrl.isNotEmpty)
        CircleIconButton(
          size: size,
          tooltip: 'LinkedIn',
          icon: const FaIcon(FontAwesomeIcons.linkedinIn),
          onPressed: () => UrlHelper.open(MyTexts.linkedInUrl),
        ),
      if (MyTexts.githubUrl.isNotEmpty)
        CircleIconButton(
          size: size,
          tooltip: 'GitHub',
          icon: const FaIcon(FontAwesomeIcons.github),
          onPressed: () => UrlHelper.open(MyTexts.githubUrl),
        ),
      if (showPhone)
        CircleIconButton(
          size: size,
          tooltip: MyTexts.phone,
          icon: const FaIcon(FontAwesomeIcons.phone),
          onPressed: () => UrlHelper.call(MyTexts.phoneDial),
        ),
    ];

    return Wrap(
      spacing: ASizes.sm + 4,
      runSpacing: ASizes.sm,
      children: buttons,
    );
  }
}
