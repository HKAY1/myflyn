import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn/src/controllers/campaign/campaign_tab_controller.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/strings.dart';
import 'package:myflyn/src/utilities/theme_colors.dart';

class CampaignTab extends StatelessWidget {
  final CampaignTabController controller;
  const CampaignTab({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _buildTab(0, Strings.tab1, controller),
        _buildTab(1, Strings.tab2, controller),
        _buildTab(2, Strings.tab3, controller),
      ],
    );
  }

  Widget _buildTab(int index, String title, CampaignTabController controller) {
    return Obx(() {
      final isSelected = controller.selectedTab == index;
      return GestureDetector(
        onTap: () => controller.switchTab(index),
        child: Container(
          width: Scale.screenWidth / 3,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color:
                    isSelected
                        ? ColorPallet.primaryPurple
                        : ColorPallet.subtitleGrey,
                width: isSelected ? 2 : 1,
              ),
            ),
          ),
          child: Text(
            title,
            style: ThemeService.headline6.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      );
    });
  }
}
