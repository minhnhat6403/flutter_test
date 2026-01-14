import 'package:my_flutter_app/features/sounds/data/model/sound_model.dart';

class Sound {
  final String id;
  final String title;
  final String subtitle;
  final String duration;
  final String imageUrl;
  final String category;

  Sound({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.imageUrl,
    required this.category,
  });

  factory Sound.fromModel(SoundModel model) {
    return Sound(
      id: model.id,
      title: model.title,
      subtitle: model.subtitle,
      duration: model.duration,
      imageUrl: model.imageUrl,
      category: model.category,
    );
  }
}