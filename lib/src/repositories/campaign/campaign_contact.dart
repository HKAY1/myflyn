import 'package:myflyn/src/repositories/campaign/campaign_model.dart';

abstract class CampaignContact {
  Future<List<CampaignModel>> fetchCampaignData({required int index});
}
