import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:myflyn/src/controllers/campaign/campaign_detail_controller.dart';

class CampaignTabController extends GetxController {
  final RxInt _selectedTab = 0.obs;

  int get selectedTab => _selectedTab.value;

  final PageController pageController = PageController();

  void switchTab(int index) {
    if (index == _selectedTab.value) return;
    if (index >= 0 && index <= 2) {
      _selectedTab.value = index;
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      Get.find<CampaignDetailController>().fetchCampaignData(index);
    }
  }
}
