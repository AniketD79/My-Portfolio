import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../commons/widgets/buttons/app_button.dart';
import '../../../../commons/widgets/cards/app_card.dart';
import '../../../../commons/widgets/inputs/app_text_field.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';
import '../../../../utils/helpers/context_extensions.dart';
import '../../../../utils/helpers/validators.dart';
import '../../controller/contact_controller.dart';

class ContactForm extends StatelessWidget {
  const ContactForm({super.key});

  @override
  Widget build(BuildContext context) {
    final c = ContactController.instance;
    const gap = SizedBox(height: ASizes.md, width: ASizes.md);

    final name = AppTextField(
      controller: c.nameCtrl,
      label: MyTexts.nameLabel,
      icon: Icons.person_outline_rounded,
      validator: AValidators.required,
    );
    final email = AppTextField(
      controller: c.emailCtrl,
      label: MyTexts.emailLabel,
      icon: Icons.alternate_email_rounded,
      keyboardType: TextInputType.emailAddress,
      validator: AValidators.email,
    );

    return AppCard(
      hoverable: false,
      padding: EdgeInsets.all(
        context.responsive(mobile: ASizes.lg, desktop: ASizes.xl),
      ),
      child: Form(
        key: c.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Send a message', style: context.text.headlineSmall),
            const SizedBox(height: ASizes.lg),
            if (context.isMobile) ...[
              name,
              gap,
              email,
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: name),
                  gap,
                  Expanded(child: email),
                ],
              ),
            gap,
            AppTextField(
              controller: c.subjectCtrl,
              label: MyTexts.subjectLabel,
              icon: Icons.subject_rounded,
            ),
            gap,
            AppTextField(
              controller: c.messageCtrl,
              label: MyTexts.messageLabel,
              icon: Icons.chat_bubble_outline_rounded,
              maxLines: 6,
              keyboardType: TextInputType.multiline,
              validator: AValidators.message,
            ),
            const SizedBox(height: ASizes.lg),
            Obx(
              () => AppButton.primary(
                label: c.isLoading ? MyTexts.sending : MyTexts.sendMessage,
                icon: Icons.send_rounded,
                isLoading: c.isLoading,
                expand: true,
                onPressed: () => c.submit(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
