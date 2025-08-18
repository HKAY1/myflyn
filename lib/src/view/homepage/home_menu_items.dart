import 'package:flutter/material.dart';
import 'package:myflyn/src/services/theme_service.dart';
import 'package:myflyn/src/utilities/assets.dart';
import 'package:myflyn/src/utilities/navigation.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/utilities/strings.dart';
import 'package:myflyn/src/utilities/theme_colors.dart';
import 'package:myflyn/src/utilities/widgets/icon_from_image.dart';

class HomeMenuItems extends StatelessWidget {
  const HomeMenuItems({super.key});

  @override
  Widget build(BuildContext context) {
    final List menuItems = [
      {
        'icon': Assets.user,
        'title': Strings.myInformation,
        'onTap': () {
          Navigation.navigateTo(Navigation.myInformation);
        },
      },
      {'icon': Assets.note, 'title': Strings.announcement, 'onTap': () {}},
      {'icon': Assets.messages, 'title': Strings.inquiry, 'onTap': () {}},
      {'icon': Assets.messageQuestion, 'title': Strings.faq, 'onTap': () {}},
      {
        'icon': Assets.taskSquare,
        'title': Strings.termsandPolicies,
        'onTap': () {},
      },
      {'icon': Assets.logout, 'title': Strings.logout, 'onTap': () {}},
      {
        'icon': Assets.breakAway,
        'title': Strings.withdrawalOfMembership,
        'onTap': () {},
      },
    ];
    return ListView.separated(
      shrinkWrap: true,
      itemCount: menuItems.length,
      separatorBuilder: (context, index) => Divider(color: ColorPallet.grey300),
      itemBuilder: (_, i) {
        return ListTile(
          onTap: menuItems[i]['onTap'],
          leading: IconFromImage(menuItems[i]['icon'], size: 16.toScale),
          title: Text(
            menuItems[i]['title'],
            style: ThemeService.bodyText1.copyWith(fontWeight: FontWeight.w600),
          ),
          trailing: IconFromImage(Assets.arrow, size: 16.toScale),
        );
      },
    );
  }
}
