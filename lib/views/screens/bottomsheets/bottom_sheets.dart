import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

// Bottom Sheets
void SizeGuideBottomSheet(BuildContext context) {
  Get.bottomSheet(
    isScrollControlled: true,
    Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        decoration: const BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Title
            MyText(
              text: 'Size Guide',
              size: 22,
              color: kBlack,
              textAlign: TextAlign.center,
              paddingBottom: 20,
              weight: FontWeight.w700,
            ),

            /// Scrollable Table
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: MaterialStateColor.resolveWith(
                  (states) => kSubText.withOpacity(0.1),
                ),
                columns: const [
                  DataColumn(label: Text("US")),
                  DataColumn(label: Text("UK")),
                  DataColumn(label: Text("FR")),
                  DataColumn(label: Text("IT")),
                  DataColumn(label: Text("AU")),
                  DataColumn(label: Text("EU")),
                  DataColumn(label: Text("JP")),
                  DataColumn(label: Text("CN")),
                ],
                rows: const [
                  DataRow(
                    cells: [
                      DataCell(Text("0")),
                      DataCell(Text("2")),
                      DataCell(Text("32")),
                      DataCell(Text("36")),
                      DataCell(Text("4")),
                      DataCell(Text("30")),
                      DataCell(Text("1")),
                      DataCell(Text("150/76A")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("2")),
                      DataCell(Text("4")),
                      DataCell(Text("34")),
                      DataCell(Text("38")),
                      DataCell(Text("6")),
                      DataCell(Text("32")),
                      DataCell(Text("3")),
                      DataCell(Text("155/80A")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("4")),
                      DataCell(Text("6")),
                      DataCell(Text("36")),
                      DataCell(Text("40")),
                      DataCell(Text("8")),
                      DataCell(Text("34")),
                      DataCell(Text("5")),
                      DataCell(Text("160/84A")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("6")),
                      DataCell(Text("8")),
                      DataCell(Text("38")),
                      DataCell(Text("42")),
                      DataCell(Text("10")),
                      DataCell(Text("36")),
                      DataCell(Text("7")),
                      DataCell(Text("165/88A")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("8")),
                      DataCell(Text("10")),
                      DataCell(Text("40")),
                      DataCell(Text("44")),
                      DataCell(Text("12")),
                      DataCell(Text("38")),
                      DataCell(Text("9")),
                      DataCell(Text("170/92A")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("10")),
                      DataCell(Text("12")),
                      DataCell(Text("42")),
                      DataCell(Text("46")),
                      DataCell(Text("14")),
                      DataCell(Text("40")),
                      DataCell(Text("11")),
                      DataCell(Text("175/96A")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("12")),
                      DataCell(Text("14")),
                      DataCell(Text("44")),
                      DataCell(Text("48")),
                      DataCell(Text("16")),
                      DataCell(Text("42")),
                      DataCell(Text("13")),
                      DataCell(Text("180/100A")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("14")),
                      DataCell(Text("16")),
                      DataCell(Text("46")),
                      DataCell(Text("50")),
                      DataCell(Text("18")),
                      DataCell(Text("44")),
                      DataCell(Text("15")),
                      DataCell(Text("185/104A")),
                    ],
                  ),
                  DataRow(
                    cells: [
                      DataCell(Text("16")),
                      DataCell(Text("18")),
                      DataCell(Text("48")),
                      DataCell(Text("52")),
                      DataCell(Text("20")),
                      DataCell(Text("46")),
                      DataCell(Text("17")),
                      DataCell(Text("190/108A")),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

void ImagePreviewBottomSheet({
  required List<String> productImages,
  required int initialIndex,
}) {
  final PageController controller = PageController(initialPage: initialIndex);
  final RxInt currentPage = initialIndex.obs;

  Get.bottomSheet(
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    Container(
      padding: const EdgeInsets.all(10),
      decoration: const BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Drag handle
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              height: 5,
              width: 50,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            /// Image preview (adapts to content height)
            AspectRatio(
              aspectRatio: 1,
              child: PageView.builder(
                controller: controller,
                itemCount: productImages.length,
                onPageChanged: (index) => currentPage.value = index,
                itemBuilder: (context, index) {
                  return InteractiveViewer(
                    panEnabled: true,
                    minScale: 1,
                    maxScale: 4,
                    child: CommonImageView(
                      imagePath: productImages[index],
                      fit: BoxFit.contain,
                    ),
                  );
                },
              ),
            ),

            /// Smooth page indicator
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 20),
              child: SmoothPageIndicator(
                controller: controller,
                count: productImages.length,
                effect: WormEffect(
                  dotHeight: 8,
                  dotWidth: 8,
                  activeDotColor: kPrimaryColor,
                  dotColor: Colors.grey[300]!,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
