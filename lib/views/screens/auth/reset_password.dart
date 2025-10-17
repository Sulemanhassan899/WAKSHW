// ignore_for_file: prefer_const_constructors

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_background.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/auth/login.dart';
import 'package:WAkSHW/views/screens/dialogs/dialogs.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/double_white_contianers.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:WAkSHW/views/widget/my_textfeild.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final FocusNode _focusNodePassword = FocusNode();
  final FocusNode _focusNodeConfrimPassword = FocusNode();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_focusNodePassword.hasFocus || _focusNodeConfrimPassword.hasFocus) {
          _focusNodePassword.unfocus();
          _focusNodeConfrimPassword.unfocus();
        }
      },
      child: Scaffold(
        body: AnimatedListView(
          children: [
            Gap(20),
            Bounce(
              onTap: () {
                Get.back();
              },
              child: Row(
                children: [
                  CommonImageView(
                    imagePath: Assets.imagesBackWhite,
                    height: 32,
                  ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CommonImageView(
                      imagePath: Assets.imagesLogo,
                      height: 100,
                      radius: 20,
                    ),
                    Gap(20),
                    MyText(
                      text: "WAKSHW\nWholesale Footwear",
                      size: 20,
                      lineHeight: 1.5,
                      textAlign: TextAlign.center,
                      letterSpacing: 5,
                      color: kWhite,
                      weight: FontWeight.w900,
                    ),
                  ],
                ),
              ],
            ),
            Gap(30),
            DoubleWhiteContainers2(
              child: AnimatedColumn(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyText(
                    text: "Reset Password", // Fixed typo: "Rest" -> "Reset"
                    size: 24,
                    weight: FontWeight.w700,
                  ),
                  MyText(
                    text: "Set your new password",
                    size: 14,
                    color: kSubText,
                    textAlign: TextAlign.center,
                    weight: FontWeight.w400,
                  ),
                  SizedBox(height: 16),
                  Column(
                    children: [
                      MyTextField(
                        hint: "Password",
                        marginBottom: 12,

                        suffix: Bounce(
                          child: CommonImageView(
                            imagePath: Assets.imagesUnhide, // Change icon
                            height: 18,
                          ),
                        ),
                        focusNode: _focusNodePassword,
                      ),

                      MyTextField(
                        hint: "Confirm Password",
                        marginBottom: 12, // Toggle visibility
                        suffix: Bounce(
                          onTap: () {},
                          child: CommonImageView(
                            imagePath: Assets.imagesUnhide, // Change icon
                            height: 18,
                          ),
                        ),

                        focusNode: _focusNodeConfrimPassword,
                      ),
                    ],
                  ),
                  Gap(15),
                  MyButton(
                    onTap: () {
                      DialogHelper.RestPasswordDialog(context);
                    },
                    hasgrad: true,
                    buttonText: "Confirm",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
