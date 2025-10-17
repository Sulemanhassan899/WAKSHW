// ignore_for_file: prefer_const_constructors

import 'package:WAkSHW/constants/app_sizes.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class AllProductsScreen extends StatefulWidget {
  const AllProductsScreen({super.key});

  @override
  State<AllProductsScreen> createState() => _AllProductsScreenState();
}

class _AllProductsScreenState extends State<AllProductsScreen> {
  final List<String> images = List.generate(30, (index) {
    final imageSet = [
      Assets.imagesProduct,
      Assets.imagesProduct1,
      Assets.imagesProduct3,
      Assets.imagesProduct4,
      Assets.imagesProduct5,
    ];
    return imageSet[index % imageSet.length];
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        backgroundColor: kPrimaryColor,
        elevation: 0,
        title: MyText(
          text: "All Products",
          size: 18,
          weight: FontWeight.w600,
          color: kWhite,
        ),
        centerTitle: true,
      ),
      backgroundColor: kWhite,
      body: SingleChildScrollView(
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            Gap(16),
        
            GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: images.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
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
                    title = "WAKSHW SLIPPPERS";
                    originalPrice = "US\$200";
                    break;
                  default:
                    imagePath = Assets.imagesProduct3;
                    title = "WAKSHW SNIKERS";
                    originalPrice = "US\$300";
                }
                return Bounce(
                  onTap: () {},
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
                          imagePath: imagePath,
                          topLeftRadius: 12,
                          topRightRadius: 12,
                        ),
                        MyText(
                          text: title,
                          size: 12,
                          paddingLeft: 16,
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
                          paddingLeft: 16,
                          textAlign: TextAlign.center,
                          weight: FontWeight.w500,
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
    );
  }
}
