import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/constants/app_sizes.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/custom_animated_row.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:WAkSHW/views/widget/my_textfeild.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: Padding(
        padding: AppSizes.DEFAULT,
        child: AnimatedColumn(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AnimatedListView(
                children: [
                  HeaderAppBar(
                    title: "Edit Profile",
                    onTap: () {
                      Get.back();
                    },
                    paddingTop: 0,
                    paddingLeft: 0,
                    paddingRight: 0,
                  ),
                  AnimatedRow(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 16,
                    children: [
                      CommonImageView(
                        imagePath: Assets.imagesChatAvatarMessage,
                        height: 80,
                      ),

                      MyButton(
                        width: 200,
                        radius: 12,
                        height: 42,
                        fontSize: 14,
                        hasicon: true,
                        choiceIcon: Assets.imagesPenWhite,
                        backgroundColor: kPrimaryColor,
                        buttonText: 'Edit Avatar',
                        fontColor: kWhite,

                        hasgrad: true,
                        onTap: () {},
                      ),
                    ],
                  ),
                  MyText(
                    text: "Name",
                    size: 16,
                    paddingTop: 16,
                    color: kBlack,
                    weight: FontWeight.w700,
                  ),
                  MyTextField(marginBottom: 14, radius: 6, hint: "Rachel"),
                  MyText(
                    text: "Email Address",
                    size: 16,
                    color: kBlack,
                    weight: FontWeight.w700,
                  ),
                  MyTextField(
                    marginBottom: 14,
                    radius: 6,
                    hint: "Samuel@gmail.com",
                  ),
                  MyText(
                    text: "Phone",
                    size: 16,
                    color: kBlack,
                    weight: FontWeight.w700,
                  ),
                  MyTextField(marginBottom: 14, radius: 6, hint: "123456789"),

                  MyText(
                    text: "Password",
                    size: 16,
                    color: kBlack,
                    weight: FontWeight.w700,
                  ),
                  MyTextField(
                    marginBottom: 14,
                    radius: 6,

                    hint: "***********",
                    suffix: Padding(
                      padding: const EdgeInsets.all(3),
                      child: MyText(
                        text: "hide",
                        size: 14,
                        weight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            MyButton(
              hasicon: true,
              buttonText: 'Update',
              backgroundColor: kPrimaryColor,
              hasgrad: true,
              onTap: () {
                Get.back();
              },
            ),
            Gap(50),
          ],
        ),
      ),
    );
  }
}
