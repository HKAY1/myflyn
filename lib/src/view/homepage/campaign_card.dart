import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn/src/controllers/campaign/campaign_detail_controller.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/assets.dart';
import 'package:myflyn/src/utilities/navigation.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/strings.dart';
import 'package:myflyn/src/utilities/theme_colors.dart' show ColorPallet;
import 'package:myflyn/src/utilities/widgets/icon_from_image.dart';

class CampaignCard extends StatelessWidget {
  const CampaignCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      decoration: BoxDecoration(
        color: ColorPallet.grey200,
        border: Border.all(color: ColorPallet.grey300, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                Strings.myCampaign,
                style: ThemeService.bodyText2.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              InkWell(
                onTap: () {
                  Get.put(CampaignDetailController());
                  Navigation.navigateTo(Navigation.campaign);
                },
                child: IconFromImage(Assets.arrow, size: 16.toScale),
              ),
            ],
          ),
          SizedBox(height: Scale.screenHeight * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Text(
                    '0',
                    style: ThemeService.headline5.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ColorPallet.primaryPurple,
                    ),
                  ),
                  Text(
                    Strings.application,
                    style: ThemeService.bodyText1.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              IconFromImage(Assets.arrow, size: 10.toScale),
              Column(
                children: [
                  Text(
                    '0',
                    style: ThemeService.headline5.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ColorPallet.primaryPurple,
                    ),
                  ),
                  Text(
                    Strings.inProgress,
                    style: ThemeService.bodyText1.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              IconFromImage(Assets.arrow, size: 10.toScale),
              Column(
                children: [
                  Text(
                    '0',
                    style: ThemeService.headline5.copyWith(
                      fontWeight: FontWeight.w600,
                      color: ColorPallet.primaryPurple,
                    ),
                  ),
                  Text(
                    Strings.complete,
                    style: ThemeService.bodyText1.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
