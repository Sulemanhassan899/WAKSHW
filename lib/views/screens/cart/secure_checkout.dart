// ignore_for_file: prefer_const_constructors

import 'package:WAkSHW/views/screens/bottom_nav/BottomBarNav.dart';
import 'package:WAkSHW/views/screens/dialogs/dialogs.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/constants/app_sizes.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/cart/add_payment_method.dart';
import 'package:WAkSHW/views/screens/cart/packaging_options.dart';
import 'package:WAkSHW/views/screens/cart/shipping_address.dart';
import 'package:WAkSHW/views/screens/cart/shipping_methord.dart';
import 'package:WAkSHW/views/screens/home/home.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_dropdown.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class SecureCheckoutScreen extends StatefulWidget {
  const SecureCheckoutScreen({super.key});

  @override
  State<SecureCheckoutScreen> createState() => _SecureCheckoutScreenState();
}

class _SecureCheckoutScreenState extends State<SecureCheckoutScreen> {
  String selectedSize = "US 8";
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: Column(
        children: [
          // Header
          HeaderAppBar(
            title: "Secure Checkout",
            onTap: () {
              Get.back();
            },
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(20),

                  // Ship To Section
                  _buildSectionTile(
                    title: "Ship To",
                    subtitle: "Where would you like to ship?",
                    onTap: () {
                      Get.to(() => AddShippingAddressScreen());
                    },
                  ),

                  // Payment Section
                  _buildSectionTile(
                    title: "Payment",
                    subtitle: "How would you like to pay?",
                    onTap: () {
                      Get.to(() => AddPaymentMethodScreen());
                    },
                  ),

                  // Shipping Method Section
                  _buildSectionTile(
                    title: "Shipping Method",
                    subtitle:
                        "International Shipping\n\$65 • 1-2 Business Days",
                    onTap: () {
                      Get.to(() => ShippingMethodScreen());
                    },
                  ),

                  // Packaging Options Section
                  _buildSectionTile(
                    title: "Packaging Options",
                    subtitle: "Eco-friendly Packaging",
                    onTap: () {
                      Get.to(() => PackagingOptionsScreen());
                    },
                  ),

                  // // Size & Qty Dropdowns
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: CustomDropDown(
                  //         hint: "Select Size",
                  //         labelText: "Size",
                  //         items: ["US 7", "US 8", "US 9", "US 10"],
                  //         selectedValue: selectedSize,
                  //         onChanged: (value) {
                  //           setState(() {
                  //             selectedSize = value;
                  //           });
                  //         },
                  //       ),
                  //     ),
                  //     Gap(16),
                  //     Expanded(
                  //       child: CustomDropDown(
                  //         hint: "Select Carton",
                  //         labelText: "Cartons",
                  //         items: ["1", "2", "3", "4"],
                  //         selectedValue: quantity.toString(),
                  //         onChanged: (value) {
                  //           setState(() {
                  //             quantity = int.parse(value);
                  //           });
                  //         },
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  Gap(12),
                  // // Product Section
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product Image
                      CommonImageView(
                        imagePath: Assets.imagesProduct1,
                        height: 150,
                      ),
                      Gap(16),

                      // Product Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyText(
                              text: "WAKSHW SLIPPPERS",
                              size: 16,
                              weight: FontWeight.w600,
                            ),
                            Gap(4),
                            MyText(
                              text: "Packing: 2 Carton of 12 items each",
                              size: 14,
                              weight: FontWeight.w400,
                            ),
                            Gap(4),
                            MyText(
                              text: "Color: Black",
                              size: 14,
                              weight: FontWeight.w400,
                            ),
                            Gap(8),
                            MyText(
                              text:
                                  "This item is returnable for a full refund within 28 days from the date that the order was delivered to you.",
                              size: 12,
                              weight: FontWeight.w400,
                              color: kGreyColor,
                              maxLines: 3,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Gap(20),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kGreyColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: MyText(
                      text: "Payment Summary",
                      size: 14,
                      weight: FontWeight.w600,
                      color: kBlack,
                    ),
                  ),

                  Gap(20),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Order Qty ",
                            size: 16,
                            weight: FontWeight.w600,
                          ),
                          Row(
                            spacing: 4,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              MyText(
                                text: "2 Cartons",
                                size: 14,
                                weight: FontWeight.w600,
                              ),
                              MyText(
                                text: "(12 items each carton )",
                                size: 10,
                                color: kBlack200,
                                weight: FontWeight.w400,
                              ),
                            ],
                          ),
                        ],
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Order Subtotal ",
                            size: 16,
                            weight: FontWeight.w600,
                          ),
                          MyText(
                            text: "\$ 200",
                            size: 16,
                            color: kBlack200,
                            weight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Gap(4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Sales Tax",
                            size: 16,
                            weight: FontWeight.w600,
                          ),
                          MyText(
                            text: "\$ 200",
                            size: 16,
                            color: kBlack200,
                            weight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Shipping ",
                            size: 16,
                            weight: FontWeight.w600,
                          ),
                          MyText(
                            text: "\$ 200",
                            size: 16,
                            color: kBlack200,
                            weight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Gap(16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Order Total ",
                            size: 16,
                            weight: FontWeight.w600,
                          ),
                          MyText(
                            text: "\$ 200",
                            size: 16,
                            color: kBlack200,
                            weight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Divider(thickness: 1, color: kBorderColor),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Pay Today",
                            size: 16,
                            weight: FontWeight.w600,
                          ),
                          MyText(
                            text: "\$ 200",
                            size: 16,
                            color: kBlack200,
                            weight: FontWeight.w400,
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Remaining Balance",
                            size: 16,
                            weight: FontWeight.w600,
                          ),
                          MyText(
                            text: "\$ 200",
                            size: 16,
                            color: kBlack200,
                            weight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ],
                  ),

                  Gap(40),
                  MyText(
                    text:
                        "* Taxes and duties are calculated according to the applicable laws of the state or country an item is shipped to.",
                    size: 12,
                    weight: FontWeight.w400,
                    color: kGreyColor,
                    maxLines: 3,
                  ),

                  Gap(40),
                ],
              ),
            ),
          ),

          // Bottom Section
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: kWhite,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Column(
              children: [
                // Place Order Button
                MyButton(
                  onTap: () {
                    DialogHelper.PaymentDialog(context);
                  },
                  buttonText: "Confirm",
                  hasgrad: true,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),

                Gap(16),

                // Terms and Privacy
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 12,
                      color: kGreyColor,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(
                        text: "By clicking Place Your Order, you agree to our ",
                      ),
                      TextSpan(
                        text: "Terms & Conditions",
                        style: TextStyle(
                          color: kPrimaryColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      TextSpan(text: " and "),
                      TextSpan(
                        text: "Privacy Policy",
                        style: TextStyle(
                          color: kPrimaryColor,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      TextSpan(text: "."),
                    ],
                  ),
                ),

                Gap(20),

                // Bottom indicator
                Container(
                  width: 134,
                  height: 5,
                  decoration: BoxDecoration(
                    color: kBlack,
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTile({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Bounce(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: title,
                        size: 16,
                        weight: FontWeight.w600,
                        color: kBlack,
                      ),
                      Gap(4),
                      MyText(
                        text: subtitle,
                        size: 14,
                        weight: FontWeight.w400,
                        color: kGreyColor,
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios, color: kGreyColor, size: 16),
              ],
            ),
          ),
          Divider(thickness: 1, color: kDividerColor),
        ],
      ),
    );
  }
}
