import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:WAkSHW/views/widget/my_textfeild.dart';

class AddShippingAddressScreen extends StatefulWidget {
  const AddShippingAddressScreen({super.key});

  @override
  State<AddShippingAddressScreen> createState() =>
      _AddShippingAddressScreenState();
}

class _AddShippingAddressScreenState extends State<AddShippingAddressScreen> {
  final TextEditingController _firstNameController = TextEditingController(
    text: "mobbin",
  );
  final TextEditingController _lastNameController = TextEditingController(
    text: "design",
  );
  final TextEditingController _phoneController = TextEditingController(
    text: "2028522484",
  );
  final TextEditingController _countryController = TextEditingController(
    text: "United States of America",
  );
  final TextEditingController _streetController = TextEditingController(
    text: "1226 University Drive",
  );
  final TextEditingController _floorController = TextEditingController();
  final TextEditingController _cityController = TextEditingController(
    text: "Menlo Park",
  );
  final TextEditingController _stateController = TextEditingController(
    text: "California",
  );
  final TextEditingController _zipController = TextEditingController(
    text: "94025",
  );

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    _streetController.dispose();
    _floorController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: Column(
        children: [
          HeaderAppBar(
            title: "Add Shipping Address",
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
                  // Shipping Address Section
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: kGreyColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: MyText(
                      text: "SHIPPING ADDRESS",
                      size: 12,
                      weight: FontWeight.w600,
                      color: kGreyColor,
                    ),
                  ),

                  Gap(24),
                  MyText(
                    text: "First Name",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    marginBottom: 16,
                    controller: _firstNameController,
                    label: "First Name",
                  ),

                  MyText(
                    text: "Last Name",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    marginBottom: 16,
                    controller: _lastNameController,
                    label: "Last Name",
                  ),

                  // Phone Number
                  MyText(
                    text: "Phone Number",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    marginBottom: 16,
                    controller: _phoneController,
                    label: "Phone Number For Delivery",
                  ),

                  // Country or Region
                  MyText(
                    text: "Country or Region",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    marginBottom: 16,
                    controller: _countryController,
                    label: "Country or Region",
                  ),

                  // Street Address
                  MyText(
                    text: "Street Address",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    marginBottom: 16,
                    controller: _streetController,
                    label: "Street Address",
                  ),

                  // Floor / Apt # (Optional)
                  MyText(
                    text: "Floor / Apt",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(
                    marginBottom: 16,
                    controller: _floorController,
                    label: "Floor / Apt # (Optional)",
                  ),

                  // City
                  MyText(
                    text: "City",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(controller: _cityController, label: "City"),

                  // State
                  MyText(
                    text: "State",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(controller: _stateController, label: "State"),

                  // Zip Code
                  MyText(
                    text: "Zip Code",
                    size: 12,
                    weight: FontWeight.w600,
                    color: kGreyColor,
                  ),
                  // First Name
                  MyTextField(controller: _zipController, label: "Zip Code"),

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
