import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/constants/app_sizes.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: AnimatedListView(
        padding: AppSizes.DEFAULT,
        children: [
          HeaderAppBar(
            title: "Terms and Condition",
            onTap: () {
              Get.back();
            },
            paddingLeft: 0,
            paddingRight: 0,
          ),
          MyText(
            text: "Introduction",
            size: 18,

            paddingBottom: 18,
            weight: FontWeight.w500,
            color: kBlack,
            textAlign: TextAlign.start,
          ),
          MyText(
            text:
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.\nUt enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
            size: 12,
            letterSpacing: 1,

            weight: FontWeight.w400,
            color: kSubText,
            paddingBottom: 18,
            textAlign: TextAlign.start,
          ),
          BulletRow(
            Text:
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt.',
          ),
          Gap(18),
          BulletRow(
            Text:
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt.',
          ),
          Gap(18),
          BulletRow(
            Text:
                'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt.',
          ),
          MyText(
            text: "Information we collect",
            size: 18,
            paddingTop: 18,

            paddingBottom: 18,

            weight: FontWeight.w500,
            textAlign: TextAlign.start,
          ),
          MyText(
            text:
                "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
            size: 12,
            letterSpacing: 1,
            weight: FontWeight.w400,
            color: kSubText,

            paddingBottom: 18,
            textAlign: TextAlign.start,
          ),
        ],
      ),
    );
  }

  Row BulletRow({required String Text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyText(text: "\u2022", size: 18, color: kSubText),

        const SizedBox(width: 8), // Space between bullet and text
        Expanded(
          child: MyText(
            text: Text,
            size: 12,
            letterSpacing: 1,

            weight: FontWeight.w400,
            color: kSubText,
            textAlign: TextAlign.start,
          ),
        ),
      ],
    );
  }
}
