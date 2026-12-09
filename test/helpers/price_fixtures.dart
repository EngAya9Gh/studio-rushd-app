import 'package:rushd_studio/features/pricing/data/models/price_list_model.dart';
import 'package:rushd_studio/features/pricing/domain/entities/price_list.dart';

/// The real `GET /prices` answer from the test server, as the API guide
/// quotes it under "The prices call".
const pricesAnswer = <String, dynamic>{
  'unit': 'credit',
  'deck': {
    'per_slide': 1,
    'add_slide': 1,
    'regenerate_slide': 1,
    'video': 5,
    'video_intro': 10,
  },
  'post': {
    'image': 2,
    'regenerate': 2,
    'other_size': 2,
    'video': 10,
    'edit_video': 10,
  },
  'plan': {'plan': 0, 'post': 1, 'reel': 10},
  'product_studio': {'photo': 2, 'ad_clip': 18, 'ad_music': 1},
  'brand_film': {
    'free_scripts_left': 0,
    'free_scripts': 0,
    'script_credits': 3,
    'per_scene': 30,
    'scene_picture': 2,
    'scene_clip': 28,
    'tiers': {
      'cinematic': {
        'scene_picture': 2,
        'scene_clip': 28,
        'per_scene': 30,
        'clip': 20,
      },
      'simple': {
        'scene_picture': 2,
        'scene_clip': 8,
        'per_scene': 10,
        'clip': 6,
      },
    },
    'resize': 2,
    'free_voice': 0,
    'own_script_credits': 2,
    'voice_per_1k': 2.25,
    'voice_min': 1,
    'info_screen': 1,
    'suggest_credits': 1,
    'image_again': 2,
    'music': 2,
    'music_sample': 1,
    'translate': 2,
    'portrait': 2,
    'rewrite_scene': 1,
    'restage': 3,
    'voice_line_sample': 1,
    'remake': 1,
    'free_remakes': 0,
  },
  'director': {'left': 40, 'cap': 40, 'free_left': 10, 'free': 10, 'price': 1},
  'catalog': {'catalog': 1, 'ai_backgrounds': 2},
  'video_studio': {'edit': 5, 'shorts': 15, 'render_again': 1, 'ai_ending': 2},
  'packs': [
    {'key': 'starter', 'credits': 100, 'sar': 75, 'label': 'Starter'},
    {'key': 'pro', 'credits': 500, 'sar': 299, 'label': 'Professional'},
    {'key': 'business', 'credits': 2000, 'sar': 999, 'label': 'Business'},
  ],
};

final PriceList samplePrices = PriceListModel.fromJson(pricesAnswer);
