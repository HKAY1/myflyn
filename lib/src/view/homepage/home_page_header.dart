import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:myflyn/src/services/permission_service.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/assets.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/strings.dart';
import 'package:myflyn/src/utilities/theme_colors.dart';
import 'package:myflyn/src/utilities/widgets/icon_from_image.dart';

class HomePageHeader extends StatelessWidget {
  const HomePageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final permissionService = Get.put(PermissionService());

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.welcomeMessage,
              style: ThemeService.headline5.copyWith(
                fontWeight: FontWeight.w400,
                height: 1.4,
              ),
            ),
            Text(
              Strings.smapleName,
              style: ThemeService.headline3.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () => permissionService.requestCameraPermission(),
          child: Container(
            height: 80.toScale,
            width: 80.toScale,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ColorPallet.grey.withValues(alpha: 0.2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconFromImage(Assets.ic5Camera, size: 30.toScale),
                Text(
                  Strings.imageRegistration,
                  style: ThemeService.bodyText2.copyWith(
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                    color: ColorPallet.textColor3,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
