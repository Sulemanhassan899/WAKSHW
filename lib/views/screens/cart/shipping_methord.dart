import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class ShippingMethodScreen extends StatefulWidget {
  const ShippingMethodScreen({super.key});

  @override
  State<ShippingMethodScreen> createState() => _ShippingMethodScreenState();
}

class _ShippingMethodScreenState extends State<ShippingMethodScreen> {
  String selectedMethod = "express"; // Default selected method

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HeaderAppBar(
            title: "Shipping Methord",
            onTap: () {
              Get.back();
            },
          ),

          // Standard Shipping
          buildShippingOption(
            title: "Standard Shipping",
            subtitle: "\$15   4-6 Business Days",
            method: "standard",
          ),

          // Express Shipping
          buildShippingOption(
            title: "Express Shipping",
            subtitle: "\$25   1-3 Business Days",
            method: "express",
          ),
        ],
      ),
    );
  }

  Widget buildShippingOption({
    required String title,
    required String subtitle,
    required String method,
  }) {
    return ListTile(
      title: MyText(text: title),
      subtitle: MyText(text: subtitle),

      trailing: Radio<String>(
        value: method,
        groupValue: selectedMethod,
        activeColor: kPrimaryColor,
        onChanged: (value) {
          setState(() {
            selectedMethod = value!;
          });
        },
      ),
      onTap: () {
        setState(() {
          selectedMethod = method;
        });
      },
    );
  }
}
