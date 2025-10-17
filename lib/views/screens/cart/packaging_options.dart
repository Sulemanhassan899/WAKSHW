import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class PackagingOptionsScreen extends StatefulWidget {
  const PackagingOptionsScreen({super.key});

  @override
  State<PackagingOptionsScreen> createState() => _PackagingOptionsScreenState();
}

class _PackagingOptionsScreenState extends State<PackagingOptionsScreen> {
  bool isEcoFriendlySelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: Column(
        children: [
          HeaderAppBar(
            title: "Packaging Options",
            onTap: () {
              Get.back();
            },
          ),

          // Content
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(20),

                  // Eco-friendly Packaging Option
                  Bounce(
                    onTap: () {
                      setState(() {
                        isEcoFriendlySelected = true;
                      });
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(
                                text: "Eco-friendly Packaging",
                                size: 16,
                                weight: FontWeight.w600,
                                color: kBlack,
                              ),
                              Gap(8),
                              MyText(
                                text:
                                    "Your order will arrive in simple yet elegant packaging as a means to reduce waste and increase sustainability.",
                                size: 14,
                                weight: FontWeight.w400,
                                color: kGreyColor,
                                maxLines: 4,
                              ),
                            ],
                          ),
                        ),
                        Gap(16),
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color:
                                  isEcoFriendlySelected
                                      ? kPrimaryColor
                                      : kGreyColor,
                              width: 2,
                            ),
                          ),
                          child:
                              isEcoFriendlySelected
                                  ? Container(
                                    margin: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: kPrimaryColor,
                                    ),
                                  )
                                  : null,
                        ),
                      ],
                    ),
                  ),

                  Gap(30),

                  // Standard Packaging Option (if needed)
                  Bounce(
                    onTap: () {
                      setState(() {
                        isEcoFriendlySelected = false;
                      });
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyText(
                                text: "Standard Packaging",
                                size: 16,
                                weight: FontWeight.w600,
                                color: kBlack,
                              ),
                              Gap(8),
                              MyText(
                                text:
                                    "Your order will arrive in our premium branded packaging with additional protective materials.",
                                size: 14,
                                weight: FontWeight.w400,
                                color: kGreyColor,
                                maxLines: 3,
                              ),
                            ],
                          ),
                        ),
                        Gap(16),
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color:
                                  !isEcoFriendlySelected
                                      ? kPrimaryColor
                                      : kGreyColor,
                              width: 2,
                            ),
                          ),
                          child:
                              !isEcoFriendlySelected
                                  ? Container(
                                    margin: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: kPrimaryColor,
                                    ),
                                  )
                                  : null,
                        ),
                      ],
                    ),
                  ),

                  Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
