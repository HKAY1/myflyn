import 'package:flutter/material.dart';
import 'package:myflyn/src/utilities/scale.dart';
import 'package:myflyn/src/view/homepage/campaign_card.dart';
import 'package:myflyn/src/view/homepage/home_page_header.dart';
import 'package:myflyn/src/view/homepage/home_menu_items.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              HomePageHeader(),
              SizedBox(height: Scale.screenHeight * 0.05),
              CampaignCard(),
              SizedBox(height: Scale.screenHeight * 0.05),
              HomeMenuItems(),
            ],
          ),
        ),
      ),
    );
  }
}
