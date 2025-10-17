// ignore_for_file: prefer_const_constructors

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  // Mock order data
  final List<Map<String, dynamic>> orders = List.generate(12, (index) {
    final images = [
      Assets.imagesProduct,
      Assets.imagesProduct1,
      Assets.imagesProduct3,
      Assets.imagesProduct4,
      Assets.imagesProduct5,
    ];
    return {
      'orderId': '#ORD${1000 + index}',
      'image': images[index % images.length],
      'date': '2025-10-${(index % 30) + 1}',
      'amount': (index + 1) * 8.5,
    };
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      appBar: AppBar(
        backgroundColor: kWhite,
        elevation: 0,
        title: MyText(
          text: "Order History",
          size: 16,
          weight: FontWeight.w600,
          color: kBlack,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: orders.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.78,
                  ),
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    return Bounce(
                      onTap: () {
                        // TODO: Navigate to order details page
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: kWhite,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CommonImageViewWithBorder(
                              topLeftRadius: 12,
                              topRightRadius: 12,
                              imagePath: order['image'],
                              width: double.infinity,
                              height: 140,
                            ),
                            MyText(
                              paddingTop: 10,
                              text: order['orderId'],
                              size: 15,
                              paddingLeft: 12,
                              weight: FontWeight.w600,
                              color: kBlack,
                            ),
                            MyText(
                              text: "Date: ${order['date']}",
                              size: 13,
                              paddingLeft: 12,
                              weight: FontWeight.w400,
                              color: kGreyColor,
                            ),
                            MyText(
                              text: "\$${order['amount'].toStringAsFixed(2)}",
                              size: 14,
                              paddingLeft: 12,

                              weight: FontWeight.w600,
                              color: kPrimaryColor,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                Gap(30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
