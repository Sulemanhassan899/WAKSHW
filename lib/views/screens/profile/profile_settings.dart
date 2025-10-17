import 'package:bounce/bounce.dart';
import 'package:WAkSHW/constants/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/constants/app_sizes.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/dialogs/dialogs.dart';
import 'package:WAkSHW/views/screens/notifications/notifications.dart';
import 'package:WAkSHW/views/screens/profile/edit_profile.dart';
import 'package:WAkSHW/views/screens/profile/help_center.dart';
import 'package:WAkSHW/views/screens/profile/privacy.dart';
import 'package:WAkSHW/views/screens/profile/terms.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/custom_animated_row.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileSettingsScreen extends StatefulWidget {
  const ProfileSettingsScreen({super.key});

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kWhite,
        elevation: 0,
        title: MyText(
          text: "Profile Settings",
          size: 16,
          weight: FontWeight.w600,
          color: kBlack,
        ),
        centerTitle: true,
      ),
      backgroundColor: kWhite,
      body: AnimatedListView(
        padding: AppSizes.DEFAULT,
        children: [
          CutomRow(
            onTap: () {
              Get.to(() => EditProfileScreen());
            },
            text: 'Edit Profile',
          ),
          Divider(thickness: 1, color: kBorderColor),
          CutomRow(
            onTap: () {
              Get.to(() => NotificationScreen());
            },
            text: 'Notifications',
          ),
          Divider(thickness: 1, color: kBorderColor),

          CutomRow(
            onTap: () {
              Get.to(() => PrivacyPolicyScreen());
            },
            text: 'Privacy Policy',
          ),
          Divider(thickness: 1, color: kBorderColor),

          CutomRow(
            onTap: () {
              Get.to(() => TermsConditionsScreen());
            },
            text: 'Terms and Conditions',
          ),
          Divider(thickness: 1, color: kBorderColor),

          CutomRow(
            onTap: () {
              Get.to(() => HelpCenterScreen());
            },
            text: 'Help Center',
          ),
          Divider(thickness: 1, color: kBorderColor),

          CutomRow(
            onTap: () {
              DialogHelper.LogoutDialog(context);
            },
            text: 'Logout',
            imagePath: Assets.imagesLogout,
          ),
        ],
      ),
    );
  }
}

class CutomRow extends StatelessWidget {
  final String text;

  final VoidCallback? onTap;
  final String? imagePath;

  const CutomRow({super.key, required this.text, this.imagePath, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Bounce(
            onTap: onTap,
            child: AnimatedRow(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 10,
                  children: [
                    MyText(text: text, size: 16, weight: FontWeight.w500),
                  ],
                ),
                CommonImageView(imagePath: Assets.imagesArrowRight, height: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
