// ignore_for_file: prefer_const_constructors

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/screens/products_detail/products_detail.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class BestSellerListviewBuilder extends StatelessWidget {
  const BestSellerListviewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MyText(
              text: "Best Seller",
              size: 20,
              paddingTop: 10,
              paddingLeft: 16,
              textAlign: TextAlign.start,
              weight: FontWeight.w700,
            ),
          ],
        ),

        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemCount: 8, // repeat 8 times
            itemBuilder: (context, index) {
              int productIndex = index % 3;
              String imagePath;
              String title;
              String originalPrice;

              switch (productIndex) {
                case 0:
                  imagePath = Assets.imagesProduct;
                  title = "WAKSHW SHOES";
                  originalPrice = "US\$440";
                  break;
                case 1:
                  imagePath = Assets.imagesProduct1;
                  title = "WAKSHW\nSLIPPPERS";
                  originalPrice = "US\$200";
                  break;
                default:
                  imagePath = Assets.imagesProduct3;
                  title = "WAKSHW\nSNIKERS";
                  originalPrice = "US\$300";
              }

              return Bounce(
                onTap: () {
                  Get.to(() => ProductsDetailScreen());
                },

                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: kBlack.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                    color: kWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AnimatedColumn(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CommonImageView(
                        imagePath: imagePath,
                        height: 100,
                        radius: 12,
                      ),
                      MyText(
                        text: title,
                        size: 12,
                        lineHeight: 0,
                        paddingTop: 10,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w600,
                      ),
                      MyText(
                        text: "Price : $originalPrice",
                        size: 12,
                        color: kGreyColor,
                        paddingTop: 6,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class CategoriesListviewBuilder extends StatelessWidget {
  const CategoriesListviewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MyText(
              text: "Explore Our Categories",
              size: 20,
              paddingTop: 10,
              paddingLeft: 16,
              textAlign: TextAlign.start,
              weight: FontWeight.w700,
            ),
          ],
        ),

        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemCount: 8, // repeat 8 times
            itemBuilder: (context, index) {
              int productIndex = index % 4;
              String imagePath;
              String title;

              switch (productIndex) {
                case 0:
                  imagePath = Assets.imagesProduct;
                  title = "Walking shoes";
                  break;
                case 1:
                  imagePath = Assets.imagesProduct1;
                  title = "Leather bags";
                  break;
                case 2:
                  imagePath = Assets.imagesProduct1;
                  title = "Kids shoes";
                  break;
                default:
                  imagePath = Assets.imagesProduct3;
                  title = "Women";
              }

              return Bounce(
                onTap: () {
                  Get.to(() => ProductsDetailScreen());
                },

                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: kBlack.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                    color: kWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AnimatedColumn(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CommonImageView(
                        imagePath: imagePath,
                        height: 100,
                        radius: 12,
                      ),
                      MyText(
                        text: title,
                        size: 16,
                        lineHeight: 0,
                        paddingTop: 10,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class NewArrivalListviewBuilder extends StatelessWidget {
  const NewArrivalListviewBuilder({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MyText(
              text: "New Arrivals",
              size: 20,
              paddingTop: 10,
              paddingLeft: 16,
              textAlign: TextAlign.start,
              weight: FontWeight.w700,
            ),
          ],
        ),

        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemCount: 8, // repeat 8 times
            itemBuilder: (context, index) {
              int productIndex = index % 4;
              String imagePath;
              String title;

              switch (productIndex) {
                case 0:
                  imagePath = Assets.imagesProduct;
                  title = "Walking shoes";
                  break;
                case 1:
                  imagePath = Assets.imagesProduct1;
                  title = "Leather bags";
                  break;
                case 2:
                  imagePath = Assets.imagesProduct1;
                  title = "Kids shoes";
                  break;
                default:
                  imagePath = Assets.imagesProduct3;
                  title = "Women";
              }

              return Bounce(
                onTap: () {
                  Get.to(() => ProductsDetailScreen());
                },

                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: kBlack.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                    color: kWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AnimatedColumn(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CommonImageView(
                        imagePath: imagePath,
                        height: 100,
                        radius: 12,
                      ),
                      MyText(
                        text: title,
                        size: 16,
                        lineHeight: 0,
                        paddingTop: 10,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class MenListviewBuilder extends StatelessWidget {
  const MenListviewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MyText(
              text: "Men",
              size: 20,
              paddingTop: 10,
              paddingLeft: 16,
              textAlign: TextAlign.start,
              weight: FontWeight.w700,
            ),
          ],
        ),

        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemCount: 8, // repeat 8 times
            itemBuilder: (context, index) {
              int productIndex = index % 3;
              String imagePath;
              String title;
              String originalPrice;

              switch (productIndex) {
                case 0:
                  imagePath = Assets.imagesProduct;
                  title = "WAKSHW SHOES";
                  originalPrice = "US\$440";
                  break;
                case 1:
                  imagePath = Assets.imagesProduct1;
                  title = "WAKSHW\nSLIPPPERS";
                  originalPrice = "US\$200";
                  break;
                default:
                  imagePath = Assets.imagesProduct3;
                  title = "WAKSHW\nSNIKERS";
                  originalPrice = "US\$300";
              }

              return Bounce(
                onTap: () {
                  Get.to(() => ProductsDetailScreen());
                },

                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: kBlack.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                    color: kWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AnimatedColumn(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CommonImageView(
                        imagePath: imagePath,
                        height: 100,
                        radius: 12,
                      ),
                      MyText(
                        text: title,
                        size: 12,
                        lineHeight: 0,
                        paddingTop: 10,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w600,
                      ),
                      MyText(
                        text: "Price : $originalPrice",
                        size: 12,
                        color: kGreyColor,
                        paddingTop: 6,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class WomenListviewBuilder extends StatelessWidget {
  const WomenListviewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MyText(
              text: "Women",
              size: 20,
              paddingTop: 10,
              paddingLeft: 16,
              textAlign: TextAlign.start,
              weight: FontWeight.w700,
            ),
          ],
        ),

        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemCount: 8, // repeat 8 times
            itemBuilder: (context, index) {
              int productIndex = index % 3;
              String imagePath;
              String title;
              String originalPrice;

              switch (productIndex) {
                case 0:
                  imagePath = Assets.imagesProduct;
                  title = "WAKSHW SHOES";
                  originalPrice = "US\$440";
                  break;
                case 1:
                  imagePath = Assets.imagesProduct1;
                  title = "WAKSHW\nSLIPPPERS";
                  originalPrice = "US\$200";
                  break;
                default:
                  imagePath = Assets.imagesProduct3;
                  title = "WAKSHW\nSNIKERS";
                  originalPrice = "US\$300";
              }

              return Bounce(
                onTap: () {
                  Get.to(() => ProductsDetailScreen());
                },

                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: kBlack.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                    color: kWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AnimatedColumn(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CommonImageView(
                        imagePath: imagePath,
                        height: 100,
                        radius: 12,
                      ),
                      MyText(
                        text: title,
                        size: 12,
                        lineHeight: 0,
                        paddingTop: 10,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w600,
                      ),
                      MyText(
                        text: "Price : $originalPrice",
                        size: 12,
                        color: kGreyColor,
                        paddingTop: 6,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class KidsListviewBuilder extends StatelessWidget {
  const KidsListviewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            MyText(
              text: "Kids",
              size: 20,
              paddingTop: 10,
              paddingLeft: 16,
              textAlign: TextAlign.start,
              weight: FontWeight.w700,
            ),
          ],
        ),

        SizedBox(
          height: 210,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemCount: 8, // repeat 8 times
            itemBuilder: (context, index) {
              int productIndex = index % 3;
              String imagePath;
              String title;
              String originalPrice;

              switch (productIndex) {
                case 0:
                  imagePath = Assets.imagesProduct;
                  title = "WAKSHW SHOES";
                  originalPrice = "US\$440";
                  break;
                case 1:
                  imagePath = Assets.imagesProduct1;
                  title = "WAKSHW\nSLIPPPERS";
                  originalPrice = "US\$200";
                  break;
                default:
                  imagePath = Assets.imagesProduct3;
                  title = "WAKSHW\nSNIKERS";
                  originalPrice = "US\$300";
              }

              return Bounce(
                onTap: () {
                  Get.to(() => ProductsDetailScreen());
                },

                child: Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: kBlack.withOpacity(0.1),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                    color: kWhite,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AnimatedColumn(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CommonImageView(
                        imagePath: imagePath,
                        height: 100,
                        radius: 12,
                      ),
                      MyText(
                        text: title,
                        size: 12,
                        lineHeight: 0,
                        paddingTop: 10,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w600,
                      ),
                      MyText(
                        text: "Price : $originalPrice",
                        size: 12,
                        color: kGreyColor,
                        paddingTop: 6,
                        textAlign: TextAlign.center,
                        weight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class Banner_image extends StatelessWidget {
  const Banner_image({
    super.key,
    required this.images,
    required this.currentIndex,
  });

  final List<String> images;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 450,
      child: Stack(
        children: [
          // AnimatedSwitcher for smooth fade transition
          AnimatedSwitcher(
            duration: Duration(seconds: 1),
            switchInCurve: Curves.easeInOutCubic,
            switchOutCurve: Curves.easeInOutCubic,
            child: CommonImageView(
              key: ValueKey<String>(images[currentIndex]),
              imagePath: images[currentIndex],
              height: 400,
              width: Get.width,
            ),
          ),
          Positioned(
            bottom: -5,
            right: 10,
            left: 10,
            child: Container(
              padding: EdgeInsets.all(16),
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: kBlack.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 4),
                  ),
                ],
                color: kWhite,
                borderRadius: BorderRadius.circular(12),
              ),
              child: AnimatedColumn(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyText(
                    text: "From Everyday to Elevated",
                    size: 20,
                    textAlign: TextAlign.center,
                    weight: FontWeight.w600,
                  ),
                  MyText(
                    text:
                        "Explore pieces that turn daily wear into wearable masterpieces.",
                    size: 12,
                    color: kGreyColor,
                    textAlign: TextAlign.center,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
