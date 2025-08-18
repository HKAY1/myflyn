import 'package:flutter/material.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/assets.dart';
import 'package:myflyn/src/utilities/navigation.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/strings.dart';
import 'package:myflyn/src/utilities/theme_colors.dart';
import 'package:myflyn/src/utilities/widgets/button.dart';
import 'package:myflyn/src/utilities/widgets/form_fields.dart';
import 'package:myflyn/src/utilities/widgets/icon_from_image.dart';

class SetPassword extends StatelessWidget {
  const SetPassword({super.key});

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
                Strings.setPassword,
                style: ThemeService.headline3.copyWith(
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              SizedBox(height: Scale.screenHeight * 0.05),
              FormFeild(
                isRequired: true,
                controller: TextEditingController(),
                lable: Strings.defaultPassword,
                hintText: Strings.passwordHint,
                enabled: true,
              ),
              SizedBox(height: Scale.screenHeight * 0.02),
              FormFeild(
                isRequired: true,
                controller: TextEditingController(),
                lable: Strings.newPassword,
                hintText: Strings.passwordHint,
                enabled: true,
              ),

              SizedBox(height: Scale.screenHeight * 0.02),
              FormFeild(
                isRequired: true,
                controller: TextEditingController(),
                lable: Strings.verifyPassword,
                hintText: Strings.verifyHint,
                enabled: true,
              ),
              Spacer(),
              Button(
                onTap: () {},
                width: double.maxFinite,
                height: 48,
                radius: 8,
                text: Strings.complete,
                color: ColorPallet.subtitleGrey,
                textStyle: ThemeService.bodyText1.copyWith(
                  color: ColorPallet.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
