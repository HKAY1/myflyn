import 'package:myflyn/src/repositories/campaign/campaign_contact.dart';
import 'package:myflyn/src/repositories/campaign/campaign_model.dart';
import 'package:myflyn/src/utilities/assets.dart';

final class CampaignRepo implements CampaignContact {
  CampaignRepo._();
  static final CampaignRepo instance = CampaignRepo._();

  final data = [
    {
      'image': Assets.image1,
      'title': '회사명 나오는 자리',
      'description': '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나...',
      'tags': ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
    },
    {
      'image': Assets.image2,
      'title': '회사명 나오는 자리',
      'description': '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나...',
      'tags': ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
    },
    {
      'image': Assets.image3,
      'title': '회사명 나오는 자리',
      'description': '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나...',
      'tags': ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
    },
    {
      'image': Assets.image4,
      'title': '회사명 나오는 자리',
      'description': '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나...',
      'tags': ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
    },
    {
      'image': Assets.image5,
      'title': '회사명 나오는 자리',
      'description': '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나...',
      'tags': ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
    },
    {
      'image': Assets.image1,
      'title': '회사명 나오는 자리',
      'description': '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나...',
      'tags': ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
    },
    {
      'image': Assets.image2,
      'title': '회사명 나오는 자리',
      'description': '소개말 나오는 자리입니다 한줄만 나옵니다. 소개말 나...',
      'tags': ['F&B', '패션', '육아/키즈', '리빙/인테리어'],
    },
  ];
  @override
  Future<List<CampaignModel>> fetchCampaignData({required int index}) {
    return Future.delayed(
      const Duration(seconds: 2),
      () => data.map((e) => CampaignModel.fromMap(e)).toList(),
    );
  }
}
