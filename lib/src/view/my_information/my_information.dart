import 'package:flutter/material.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/assets.dart';
import 'package:myflyn/src/utilities/navigation.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/strings.dart';
import 'package:myflyn/src/utilities/theme_colors.dart';
import 'package:myflyn/src/utilities/widgets/icon_from_image.dart';

class MyInformation extends StatelessWidget {
  const MyInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => Navigation.back(),
                child: Transform.flip(
                  flipX: true,
                  child: IconFromImage(Assets.arrow, size: 24.toScale),
                ),
              ),
              SizedBox(height: Scale.screenHeight * 0.02),
              Text(
                Strings.myInformation,
                style: ThemeService.headline3.copyWith(
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              SizedBox(height: Scale.screenHeight * 0.05),
              ListTile(
                onTap: () => Navigation.navigateTo(Navigation.basicInformation),
                title: Text(
                  Strings.basicInfo,
                  style: ThemeService.bodyText1.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconFromImage(Assets.arrow, size: 16.toScale),
              ),
              Divider(color: ColorPallet.grey300),
              ListTile(
                onTap: () => Navigation.navigateTo(Navigation.setPassword),
                title: Text(
                  Strings.setPassword,
                  style: ThemeService.bodyText1.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconFromImage(Assets.arrow, size: 16.toScale),
              ),
              Divider(color: ColorPallet.grey300),
              ListTile(
                title: Text(
                  Strings.categoryOfInterest,
                  style: ThemeService.bodyText1.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: IconFromImage(Assets.arrow, size: 16.toScale),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
