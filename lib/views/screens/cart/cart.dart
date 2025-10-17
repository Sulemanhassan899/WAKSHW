// ignore_for_file: prefer_const_constructors

import 'package:WAkSHW/views/widget/custom_dropdown.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/constants/app_sizes.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/cart/secure_checkout.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: Column(
        children: [
          Expanded(
            child: AnimatedListView(
              padding: AppSizes.DEFAULT,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 40,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: "Shopping Cart",
                        size: 16,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
                CartItem(),
                Gap(20),
                CartItem(),
                Gap(20),
                CartItem(),
                Gap(20),

                // 🧾 Order Summary
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: kGreyColor2,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Order Total",
                            size: 14,
                            weight: FontWeight.w600,
                          ),
                          MyText(
                            text: "\$1277",
                            size: 14,
                            weight: FontWeight.w600,
                          ),
                        ],
                      ),
                      Gap(16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Est. Pay Today",
                            size: 12,
                            weight: FontWeight.w500,
                          ),
                          MyText(
                            text: "\$286",
                            size: 14,
                            weight: FontWeight.w600,
                            color: Colors.orange,
                          ),
                        ],
                      ),
                      Gap(12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyText(
                            text: "Est. Remaining Balance",
                            size: 12,
                            weight: FontWeight.w500,
                          ),
                          MyText(
                            text: "\$637",
                            size: 12,
                            weight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Gap(30),

                MyButton(
                  onTap: () {
                    Get.to(() => SecureCheckoutScreen());
                  },
                  buttonText: "Checkout",
                  hasgrad: true,
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
                Gap(40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CartItem extends StatefulWidget {
  const CartItem({super.key});

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {
  int quantity = 1;
  String? errorMessage;
  String selectedSize = "US 8";

  // Product details
  final String itemName = "Perfect for casual wear";
  final String brand = "WAKSHW";
  final String color = "White";
  final double price = 2990.00;
  final double deposit = 1495.00;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Product Image
            CommonImageView(
              imagePath: Assets.imagesProduct1,
              fit: BoxFit.cover,
              height: 120,
            ),
            const Gap(16),

            // 📄 Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: itemName,
                    size: 14,
                    weight: FontWeight.w600,
                    maxLines: 2,
                  ),
                  const Gap(4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: brand,
                        size: 12,
                        color: kGreyColor,
                        weight: FontWeight.w400,
                      ),
                      MyText(
                        text: "Color: $color",
                        size: 14,
                        color: kGreyColor,
                        weight: FontWeight.w400,
                      ),
                    ],
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyText(
                        text: "\$${price.toStringAsFixed(2)}",
                        size: 14,
                        weight: FontWeight.w700,
                      ),
                      MyText(
                        text: "(\$${deposit.toStringAsFixed(2)})",
                        size: 14,
                        color: kGreyColor,
                        weight: FontWeight.w400,
                      ),
                    ],
                  ),
                  Gap(4),
                  // ➕➖ Quantity Selector + Remove Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Quantity Selector
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: kBorderColor),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Bounce(
                              onTap: () {
                                setState(() {
                                  if (quantity > 1) {
                                    quantity--;
                                    errorMessage = null;
                                  } else {
                                    errorMessage = "Minimum order is 1 carton.";
                                  }
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 8,
                                ),
                                child: const Icon(Icons.remove, size: 20),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              child: MyText(
                                text:
                                    "$quantity Carton${quantity > 1 ? 's' : ''}",
                                size: 12,
                                weight: FontWeight.w500,
                              ),
                            ),
                            Bounce(
                              onTap: () {
                                setState(() {
                                  quantity++;
                                  errorMessage = null;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                child: const Icon(Icons.add, size: 20),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ❌ Remove Button
                      Bounce(
                        onTap: () {
                          // TODO: Handle item removal
                        },
                        child: MyText(
                          text: "Remove",
                          size: 16,
                          color: kredColor,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),

                  // ⚠️ Error Message (if any)
                  if (errorMessage != null) ...[
                    const Gap(10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: Colors.redAccent),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Colors.redAccent,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: MyText(
                              text: errorMessage!,
                              size: 14,
                              color: Colors.redAccent,
                              weight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        const Gap(12),

        Container(
          height: 1,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: kBorderColor,
          ),
        ),
      ],
    );
  }
}
