import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn/src/controllers/campaign/campaign_tab_controller.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/assets.dart';
import 'package:myflyn/src/utilities/navigation.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/strings.dart';
import 'package:myflyn/src/utilities/widgets/icon_from_image.dart';
import 'package:myflyn/src/view/campaign/campaign_detail_card.dart';
import 'package:myflyn/src/view/campaign/campaign_tab.dart';

class Campaign extends StatelessWidget {
  const Campaign({super.key});

  @override
  Widget build(BuildContext context) {
    final tabController = Get.put(CampaignTabController());

    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 25,
              ),
              child: InkWell(
                onTap: () => Navigation.back(),
                child: Transform.flip(
                  flipX: true,
                  child: IconFromImage(Assets.arrow, size: 24.toScale),
                ),
              ),
            ),
            SizedBox(height: Scale.screenHeight * 0.02),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                Strings.campaignHeader,
                style: ThemeService.headline3.copyWith(
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),
            SizedBox(height: Scale.screenHeight * 0.02),
            CampaignTab(controller: tabController),
            SizedBox(height: Scale.screenHeight * 0.02),
            Expanded(
              child: PageView(
                controller: tabController.pageController,
                onPageChanged: (index) => tabController.switchTab(index),
                children: [
                  CampaignDetailCard(tabIndex: 0),
                  CampaignDetailCard(tabIndex: 1),
                  CampaignDetailCard(tabIndex: 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
