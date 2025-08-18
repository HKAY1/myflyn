import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn/src/controllers/campaign/campaign_detail_controller.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/theme_colors.dart';
import 'package:myflyn/src/utilities/widgets/chip_list_horizontal.dart';

class CampaignDetailCard extends StatelessWidget {
  final int tabIndex;
  const CampaignDetailCard({super.key, required this.tabIndex});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CampaignDetailController>();

    return Obx(() {
      if (controller.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }

      return ListView.separated(
        shrinkWrap: true,
        itemCount: controller.campaignData.length,
        padding: EdgeInsets.symmetric(horizontal: 20),
        separatorBuilder:
            (context, index) => SizedBox(height: Scale.screenHeight * 0.02),
        itemBuilder: (_, i) {
          return FittedBox(
            child: SizedBox(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: Scale.screenWidth * 0.24,
                    child: Image.asset(
                      controller.campaignData[i].image,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 10.toScale),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.campaignData[i].title,
                        style: ThemeService.bodyText1.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 10.toScale),
                      Text(
                        controller.campaignData[i].description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: ThemeService.bodyText2.copyWith(
                          fontWeight: FontWeight.w400,
                          color: ColorPallet.textColor3,
                        ),
                      ),
                      SizedBox(height: Scale.screenHeight * 0.02),
                      SizedBox(
                        width: Scale.screenWidth * 0.6,
                        child: ChipListHorizontal(
                          items: controller.campaignData[i].tags,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
