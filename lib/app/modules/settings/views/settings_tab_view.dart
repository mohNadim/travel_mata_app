import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:travel_mate_app/app/core/app_theme.dart';
import 'package:travel_mate_app/app/modules/settings/controllers/settings_controller.dart';
import 'package:travel_mate_app/app/routes/app_pages.dart';

import '../../home/widgets/home_sections.dart';
import '../widgets/edit_profile_dialog.dart';
import '../widgets/settings_caption.dart';

class SettingsTabView extends GetView<SettingsController> {
  const SettingsTabView({super.key});

  @override
  Widget build(BuildContext context) {
    final SettingsController settingsController =
        Get.isRegistered<SettingsController>()
            ? Get.find<SettingsController>()
            : Get.put(SettingsController());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const HomeHeader(title: 'Home'),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Color(0x12000000),
                blurRadius: 20,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: GetBuilder<SettingsController>(
            init: settingsController,
            builder: (settingsController) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFEFE9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          settingsController.profileName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 26),
                  const SettingsCaption('Account Settings'),
                  SettingsActionTile(
                    title: 'Edit profile',
                    onTap: () {
                      settingsController.syncProfileEditors();
                      showDialog<void>(
                        context: context,
                        builder: (_) => const EditProfileDialog(),
                      );
                    },
                  ),
                  SettingsActionTile(
                    title: 'Change password',
                    onTap: () => Get.snackbar(
                      'Password',
                      'Reset flow can be linked here.',
                      snackPosition: SnackPosition.BOTTOM,
                    ),
                  ),
                  Row(
                    children: [
                      const Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            'Push notifications',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: AppColors.text,
                            ),
                          ),
                        ),
                      ),
                      Switch.adaptive(
                        value: settingsController.pushNotificationsEnabled,
                        activeThumbColor: AppColors.primary,
                        activeTrackColor: const Color(0xFFFFD7CC),
                        onChanged: settingsController.togglePushNotifications,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const SettingsCaption('More'),
                  SettingsActionTile(title: 'About us', onTap: () {}),
                  SettingsActionTile(title: 'Privacy policy', onTap: () {}),
                  SettingsActionTile(
                    title: 'Terms and conditions',
                    onTap: () => Get.toNamed(Routes.TERMS),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
