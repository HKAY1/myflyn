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

class BasicInformation extends StatelessWidget {
  const BasicInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25),
          child: SingleChildScrollView(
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
                  Strings.basicInfo,
                  style: ThemeService.headline3.copyWith(
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: Scale.screenHeight * 0.05),
                FormFeild(
                  isRequired: false,
                  controller: TextEditingController(text: 'asdf123'),
                  lable: Strings.id,
                  enabled: false,
                ),
                SizedBox(height: Scale.screenHeight * 0.02),
                FormFeild(
                  isRequired: false,
                  controller: TextEditingController(text: 'asdf123@naver.com'),
                  lable: Strings.email,
                  enabled: true,
                ),
                SizedBox(height: Scale.screenHeight * 0.02),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: FormFeild(
                        isRequired: false,
                        controller: TextEditingController(
                          text: '010-1234-5678',
                        ),
                        lable: Strings.phoneNumber,
                        enabled: true,
                      ),
                    ),
                    SizedBox(width: 10.toScale),
                    Button(
                      onTap: () {},
                      width: 85,
                      height: 52,
                      radius: 8,
                      text: Strings.change,
                      textStyle: ThemeService.bodyText1.copyWith(
                        color: ColorPallet.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Scale.screenHeight * 0.02),
                FormFeild(
                  isRequired: false,
                  controller: TextEditingController(text: '장발산'),
                  lable: Strings.nickName,
                  enabled: true,
                ),
                SizedBox(height: Scale.screenHeight * 0.02),
                FormFeild(
                  isRequired: false,
                  controller: TextEditingController(text: 'ffkdo_sa'),
                  lable: Strings.instaId,
                  enabled: true,
                ),
                SizedBox(height: Scale.screenHeight * 0.02),
                FormFeild(
                  isRequired: false,
                  controller: TextEditingController(
                    text: 'https://www.naver.com/',
                  ),
                  lable: Strings.workLink,
                  enabled: true,
                ),
                SizedBox(height: Scale.screenHeight * 0.02),
                FormFeild(
                  isRequired: false,
                  controller: TextEditingController(text: '포트폴리오.pdf'),
                  lable: Strings.portFolio,
                  enabled: true,
                  suffixWidget: IconFromImage(Assets.file),
                ),
                SizedBox(height: Scale.screenHeight * 0.03),
                Button(
                  onTap: () {},
                  width: double.maxFinite,
                  height: 48,
                  radius: 8,
                  text: Strings.change,
                  color: ColorPallet.subtitleGrey,
                  textStyle: ThemeService.bodyText1.copyWith(
                    color: ColorPallet.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
