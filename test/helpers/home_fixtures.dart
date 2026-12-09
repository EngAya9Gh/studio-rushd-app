import 'package:rushd_studio/features/auth/domain/entities/user.dart';
import 'package:rushd_studio/features/home/domain/entities/home_overview.dart';

/// `GET /home` as the API reference shows it.
const homeAnswer = <String, dynamic>{
  'user': {
    'id': 87,
    'email': 'sara@example.com',
    'name': 'Sara',
    'credits': 120,
    'default_theme_key': 'qahwa-house',
  },
  'credits': 120,
  'brand': {
    'id': 12,
    'key': 'qahwa-house',
    'name': 'Qahwa House',
    'palette': {'background': '#00384D', 'primary': '#00C2D8'},
    'logo_url': '/api/v1/themes/12/logo?mt=abc',
  },
  'today': '2026-12-08',
  'today_post': {
    'plan_id': 5,
    'item_id': 141,
    'date': '2026-12-08',
    'platform': 'instagram',
    'topic': 'قهوة الصباح بنكهة الهيل',
    'status': 'generated',
    'post_id': 311,
    'thumb_url': '/api/v1/social/311/image?mt=abc',
  },
  'in_progress': <Object>[],
};

const homeOverview = HomeOverview(
  user: User(
    id: 87,
    email: 'sara@example.com',
    name: 'Sara',
    credits: 86,
    defaultThemeKey: 'rawaa',
  ),
  credits: 86,
  brand: BrandSummary(id: 12, key: 'rawaa', name: 'رِواء للعناية'),
  todayPost: TodayPost(
    planId: 5,
    itemId: 141,
    topic: 'سيروم الترطيب وصل',
    platform: 'instagram',
    status: 'generated',
    postId: 311,
  ),
);
