import 'package:my_flutter_app/features/sounds/data/model/sound_category_model.dart';

class SoundCategory {
  final String id;
  final String name;
  final bool isSelected;

  SoundCategory({
    required this.id,
    required this.name,
    this.isSelected = false,
  });

  factory SoundCategory.fromModel(SoundCategoryModel model) {
    return SoundCategory(
      id: model.id,
      name: model.name,
      isSelected: model.isSelected,
    );
  }
}