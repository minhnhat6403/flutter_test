import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound_category.dart';

class SoundData {
  final List<SoundCategory> categories;
  final List<Sound> sounds;

  SoundData({required this.categories, required this.sounds});
}
