// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/constants/app_sizes.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/bottomsheets/bottom_sheets.dart';
import 'package:WAkSHW/views/screens/dialogs/dialogs.dart';
import 'package:WAkSHW/views/screens/cart/cart.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/my_button_new.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class ProductsDetailScreen extends StatefulWidget {
  const ProductsDetailScreen({super.key});

  @override
  State<ProductsDetailScreen> createState() => _ProductsDetailScreenState();
}

class _ProductsDetailScreenState extends State<ProductsDetailScreen> {
  final PageController _pageController = PageController();
  final List<String> productImages = [
    Assets.imagesProduct1,
    Assets.imagesProduct,
    Assets.imagesProduct3,
    Assets.imagesProduct4,
    Assets.imagesProduct5,
  ];

  String? selectedSize;
  final List<String> sizes = [
    "US 0",
    "US 2",
    "US 4",
    "US 6",
    "US 8",
    "US 10",
    "US 12",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: Stack(
        children: [
          AnimatedListView(
            padding: AppSizes.DEFAULT,
            children: [
              HeaderAppBar(
                paddingLeft: 0,
                paddingRight: 0,
                title: "Shopping Cart",
                onTap: () {
                  Get.back();
                },
                lastItem: Bounce(
                  onTap: () {
                    Get.to(() => CartScreen());
                  },
                  child: CommonImageView(
                    imagePath: Assets.imagesCart,
                    height: 38,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyText(
                    text: "EXPECTED TO SHIP BY OCT 14,OCT 2025",
                    size: 14,
                    weight: FontWeight.w500,
                  ),
                  Container(
                    margin: EdgeInsets.only(bottom: 30, top: 10),
                    height: 2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: kPrimaryColor,
                    ),
                  ),
                ],
              ),
              // PageView for images
              SizedBox(
                height: 400,
                width: Get.width,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: productImages.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        ImagePreviewBottomSheet(
                          productImages: productImages,
                          initialIndex: index,
                        );
                      },
                      child: CommonImageView(imagePath: productImages[index]),
                    );
                  },
                ),
              ),
              Gap(16),
              // SmoothPageIndicator
              Center(
                child: SmoothPageIndicator(
                  controller: _pageController,
                  count: productImages.length,
                  effect: WormEffect(
                    dotHeight: 8,
                    dotWidth: 8,
                    activeDotColor: kPrimaryColor,
                    dotColor: Colors.grey[300]!,
                  ),
                ),
              ),
              Gap(24),
              MyText(text: "WAKSHW", size: 20, weight: FontWeight.w600),
              MyText(
                text: "High Quality Solid Color Shoes",
                size: 16,
                weight: FontWeight.w500,
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10, top: 10),
                height: 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: kBorderColor,
                ),
              ),

              Row(
                children: [
                  MyText(text: "Color", size: 20, weight: FontWeight.w600),
                ],
              ),
              Gap(8),

              ColorSelector(),
              Gap(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      MyText(text: "Size", size: 20, weight: FontWeight.w600),
                    ],
                  ),
                  Row(
                    children: [
                      MyText(
                        onTap: () {
                          SizeGuideBottomSheet(context);
                        },
                        text: "Size Guide",
                        size: 14,
                        weight: FontWeight.w400,
                      ),
                    ],
                  ),
                ],
              ),
              Gap(8),
              // Size Selection Grid
              Wrap(
                spacing: 10,
                runSpacing: 16,
                children:
                    sizes.map((size) {
                      final isSelected = selectedSize == size;
                      final isDisabled =
                          size ==
                          "US 12"; // Make US 12 disabled as shown in image
                      return Bounce(
                        onTap:
                            isDisabled
                                ? null
                                : () {
                                  setState(() {
                                    selectedSize = size;
                                  });
                                },
                        child: Container(
                          height: 40,
                          width: 60,
                          decoration: BoxDecoration(
                            color:
                                isDisabled
                                    ? Colors.grey[200]
                                    : (isSelected ? kPrimaryColor : kWhite),
                            border: Border.all(
                              color:
                                  isDisabled
                                      ? Colors.grey[300]!
                                      : (isSelected
                                          ? kPrimaryColor
                                          : kBlack300),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              size,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color:
                                    isDisabled
                                        ? kGreyColor2
                                        : (isSelected ? kWhite : kBlack),
                                decoration:
                                    isDisabled
                                        ? TextDecoration.lineThrough
                                        : null,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
              ),

              Container(
                margin: EdgeInsets.only(bottom: 20, top: 20),
                height: 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: kBorderColor,
                ),
              ),
              MyText(text: "Editor's Note", size: 20, weight: FontWeight.w700),
              MyText(
                text:
                    "Our premium shoes blend comfort, durability, and modern style, making them ideal for everyday wear. Crafted from high-quality, breathable materials, they provide a perfect balance of support and flexibility to keep your feet comfortable all day long. The sleek design complements both casual and semi-formal outfits, while the sturdy sole ensures excellent grip and long-lasting performance. Whether you're heading out for work, travel, or leisure, these shoes deliver the perfect combination of fashion and function. Ideal for those who value comfort without compromising on style ",
                size: 16,
                weight: FontWeight.w500,
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10, top: 10),
                height: 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: kBorderColor,
                ),
              ),
              MyText(
                text: "PRODUCT DETAILS",
                size: 20,
                weight: FontWeight.w700,
              ),
              MyText(
                text:
                    "Our premium shoes blend comfort, durability, and modern style, making them ideal for everyday wear. ",
                size: 14,
                weight: FontWeight.w500,
              ),
              Container(
                margin: EdgeInsets.only(bottom: 10, top: 10),
                height: 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: kBorderColor,
                ),
              ),
              MyText(text: "SIZE & FIT", size: 20, weight: FontWeight.w700),
              MyText(
                text:
                    "\u2022 True to size — we recommend ordering your usual size.\n \u2022 Designed with a comfortable, secure fit that adapts to your foot shape.\n \u2022 Lightweight sole ensures easy movement and flexibility.",
                size: 14,
                weight: FontWeight.w500,
                paddingBottom: 24,
              ),
              Gap(80),
            ],
          ),
          Positioned(
            right: 40,
            left: 40,
            bottom: 40,
            child: MyButton(
              onTap: () {
                Get.to(() => CartScreen());
              },
              buttonText: "Add To Cart",
              hasgrad: true,
              fontWeight: FontWeight.w800,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}

class ColorSelector extends StatefulWidget {
  const ColorSelector({super.key});

  @override
  _ColorSelectorState createState() => _ColorSelectorState();
}

class _ColorSelectorState extends State<ColorSelector> {
  int selectedIndex = -1;
  final List<Color> colors = [
    kWhite2,
    kContainerRedColor,
    kBlack50,
    kPrimaryColor,
    kYellowColor,
    kBlack,
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: List.generate(colors.length, (index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedIndex = index;
            });
          },
          child: Container(
            margin: EdgeInsets.only(right: 10),
            height: 30,
            width: 30,
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: colors[index],
              border: Border.all(
                color:
                    selectedIndex == index ? Colors.green : kTransperentColor,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }),
    );
  }
}
