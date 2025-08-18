import 'package:get/get.dart';
import 'package:myflyn/src/repositories/campaign/campaign_model.dart';
import 'package:myflyn/src/repositories/campaign/campaign_repo.dart';

class CampaignDetailController extends GetxController {
  final RxBool _isLoading = true.obs;
  final RxList<CampaignModel> _campaignData = <CampaignModel>[].obs;
  List<CampaignModel> get campaignData => _campaignData;
  bool get isLoading => _isLoading.value;

  final repo = CampaignRepo.instance;

  // Simulate different data for each tab
  Future<void> fetchCampaignData(int tabIndex) async {
    _isLoading.value = true;
    _campaignData.value = await repo.fetchCampaignData(index: tabIndex);
    _isLoading.value = false;
  }

  @override
  void onInit() {
    super.onInit();
    fetchCampaignData(0); // Load initial tab data
  }
}
