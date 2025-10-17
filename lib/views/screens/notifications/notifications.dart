import 'package:WAkSHW/views/widget/custom_animated_column.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:WAkSHW/constants/app_colors.dart';
import 'package:WAkSHW/constants/app_sizes.dart';
import 'package:WAkSHW/generated/assets.dart';
import 'package:WAkSHW/views/widget/app_bar.dart';
import 'package:WAkSHW/views/widget/common_image_view_widget.dart';
import 'package:WAkSHW/views/widget/custom_animated_row.dart';
import 'package:WAkSHW/views/widget/my_text_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<Map<String, String>> notifications = [
    {
      'icon': Assets.imagesNotificationItemIcon,
      'title': 'Your order has been shipped!',
      'time': '2 minutes ago',
    },
    {
      'icon': Assets.imagesNotificationItemIcon,
      'title': 'Payment received successfully.',
      'time': '5 minutes ago',
    },
    {
      'icon': Assets.imagesNotificationItemIcon,
      'title': 'New offer available today!',
      'time': 'Yesterday',
    },
  ];

  int? _activeIndex; // Track the tapped notification for color change

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhite,
      body: AnimatedListView(
        padding: AppSizes.DEFAULT,
        children: [
          HeaderAppBar(
            title: "Notifications",
            onTap: () => Get.back(),
            paddingLeft: 0,
            paddingRight: 0,
          ),
          const Gap(12),
          MyText(text: "Recent", size: 16, weight: FontWeight.w600),
          const Gap(12),

          ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: notifications.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final item = notifications[index];
              return _notificationWidget(
                index: index,
                icon: item['icon']!,
                title: item['title']!,
                time: item['time']!,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _notificationWidget({
    required int index,
    required String icon,
    required String title,
    required String time,
  }) {
    final bool isActive = _activeIndex == index;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Dismissible(
        key: Key(title + index.toString()),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: kredColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.delete, color: Colors.white, size: 28),
        ),
        onDismissed: (direction) {
          setState(() {
            notifications.removeAt(index);
          });
        },
        child: GestureDetector(
          onTap: () {
            setState(() {
              _activeIndex = index;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: 67,
            decoration: BoxDecoration(
              color: kWhite,

              border: Border.all(
                color: isActive ? Colors.black12 : kBorderColor,
              ),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: kBlack.withOpacity(0.1),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: AnimatedRow(
                children: [
                  CommonImageView(imagePath: icon, height: 40),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyText(
                        text: title,
                        color: kBlack,
                        weight: FontWeight.w500,
                      ),
                      const SizedBox(height: 4),
                      MyText(
                        text: time,
                        size: 12,
                        color: kSubText,
                        weight: FontWeight.w500,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
