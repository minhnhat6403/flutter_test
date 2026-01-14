import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';

class SoundModel extends Sound {
  SoundModel({
    required super.id,
    required super.title,
    required super.subtitle,
    required super.duration,
    required super.imageUrl,
    required super.category
  });
}
