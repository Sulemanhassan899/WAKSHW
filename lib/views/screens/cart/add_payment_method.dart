import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:WAkSHW/views/widget/my_textfeild.dart';

class AddPaymentMethodScreen extends StatefulWidget {
  const AddPaymentMethodScreen({super.key});

  @override
  State<AddPaymentMethodScreen> createState() => _AddPaymentMethodScreenState();
}

class _AddPaymentMethodScreenState extends State<AddPaymentMethodScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expirationController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  bool useExistingAddress = true;

  @override
  void dispose() {
    _fullNameController.dispose();
    _cardNumberController.dispose();
    _expirationController.dispose();
    _cvvController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: Column(
        children: [
          HeaderAppBar(
            title: "Add Payment Method",
            onTap: () {
              Get.back();
            },
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Credit Card Information Section
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kGreyColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: MyText(
                      text: "CREDIT CARD INFORMATION",
                      size: 12,
                      weight: FontWeight.w600,
                      color: kGreyColor,
                    ),
                  ),

                  Gap(24),

                  // Full Name Field
                  MyText(
                    text: "Full Name",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    controller: _fullNameController,
                    label: "Full Name",
                  ),

                  // Card Number Field with Camera Icon
                  MyText(
                    text: "Card Number ",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    controller: _cardNumberController,
                    label: "Card Number",
                    suffix: Icon(
                      Icons.camera_alt,
                      color: kPrimaryColor,
                      size: 20,
                    ),
                  ),

                  // Expiration Date Field
                  MyText(
                    text: "Expiration Date",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    controller: _expirationController,
                    label: "Expiration Date",
                  ),

                  // CVV Field
                  MyText(
                    text: "CVV",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    controller: _cvvController,
                    label: "CVV",
                    marginBottom: 30,
                  ),

                  // Billing Address Section
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kGreyColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: MyText(
                      text: "BILLING ADDRESS",
                      size: 12,
                      weight: FontWeight.w600,
                      color: kGreyColor,
                    ),
                  ),

                  Gap(24),

                  // Use Existing Address Toggle
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: "Use Existing Address",
                        size: 16,
                        weight: FontWeight.w500,
                        color: kBlack,
                      ),
                      Switch(
                        value: useExistingAddress,
                        onChanged: (value) {
                          setState(() {
                            useExistingAddress = value;
                          });
                        },
                        activeColor: kPrimaryColor,
                        activeTrackColor: kPrimaryColor.withOpacity(0.3),

                        inactiveTrackColor: kGreyColor2,
                        inactiveThumbColor: kGreyColor,
                      ),
                    ],
                  ),

                  Gap(16),

                  // Address Display/Input
                  if (useExistingAddress) ...[
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border.all(color: kGreyColor.withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: MyText(
                              text:
                                  "1226 University Dr, Menlo Park, California 94025-4221",
                              size: 14,
                              weight: FontWeight.w400,
                              color: kBlack,
                            ),
                          ),
                          Icon(Icons.keyboard_arrow_down, color: kGreyColor),
                        ],
                      ),
                    ),
                  ] else
                    ...[],

                  Gap(40),
                  MyButton(
                    onTap: () {},
                    buttonText: "Save",
                    hasgrad: true,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                  Gap(50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
