import 'package:my_flutter_app/features/sounds/data/model/sound_category_model.dart';
import 'package:my_flutter_app/features/sounds/data/model/sound_model.dart';

abstract class SoundRemoteDataSources {
  Future<List<SoundModel>> getSounds();
  Future<List<SoundCategoryModel>> getSoundCategories();
}

class SoundRemoteDataSourcesImpl implements SoundRemoteDataSources {
  @override
  Future<List<SoundCategoryModel>> getSoundCategories() async {
    return [
      SoundCategoryModel(id: '1', name: 'Relax', isSelected: false),
      SoundCategoryModel(id: '2', name: 'Focus', isSelected: false),
      SoundCategoryModel(id: '3', name: 'Sleep', isSelected: false),
      SoundCategoryModel(id: '4', name: 'Balance', isSelected: false),
    ];
  }

  @override
  Future<List<SoundModel>> getSounds() async {
    return [
      SoundModel(
        id: '1',
        title: 'Deep Ocean Calm',
        subtitle: '432 Hz healing frequency',
        duration: '30 min',
        imageUrl:
            'https://images.unsplash.com/photo-1581845912101-b79003f1b71e?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxwZWFjZWZ1bCUyMHdhdGVyJTIwb2NlYW58ZW58MXx8fHwxNzY3ODkxMjc2fDA&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Relax',
      ),
      SoundModel(
        id: '2',
        title: 'Morning Focus',
        subtitle: '40 Hz gamma waves',
        duration: '20 min',
        imageUrl:
            'https://images.unsplash.com/photo-1606316279955-cd60d66bc8ab?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzdW5zZXQlMjBza3klMjByZWxheGluZ3xlbnwxfHx8fDE3Njc4OTEyNzd8MA&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Focus',
      ),
      SoundModel(
        id: '3',
        title: 'Night Serenity',
        subtitle: '528 Hz + Delta waves',
        duration: '45 min',
        imageUrl:
            'https://images.unsplash.com/photo-1759914514194-b5883244e683?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxhYnN0cmFjdCUyMGdyYWRpZW50JTIwY2FsbWluZ3xlbnwxfHx8fDE3Njc4OTEyNzh8MA&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Sleep',
      ),
      SoundModel(
        id: '4',
        title: 'Chakra Balance',
        subtitle: '7 chakra frequencies',
        duration: '25 min',
        imageUrl:
            'https://images.unsplash.com/photo-1592895792095-85fa785192a9?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx5b2dhJTIwbWVkaXRhdGlvbiUyMG1pbmRmdWxuZXNzfGVufDF8fHx8MTc2Nzg5MTI3OHww&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Balance',
      ),
      SoundModel(
        id: '5',
        title: 'Forest Meditation',
        subtitle: '417 Hz transformation',
        duration: '35 min',
        imageUrl:
            'https://images.unsplash.com/photo-1591600843182-a5e1c8e48b2d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmb3Jlc3QlMjB0cmVlcyUyMHplbnxlbnwxfHx8fDE3Njc4Njk4NTV8MA&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Relax',
      ),
      SoundModel(
        id: '6',
        title: 'Creative Flow',
        subtitle: 'Alpha + Theta blend',
        duration: '40 min',
        imageUrl:
            'https://images.unsplash.com/photo-1696427851913-9c240f59c32e?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtZWRpdGF0aW9uJTIwY2FsbSUyMG5hdHVyZXxlbnwxfHx8fDE3Njc4NjYyMjN8MA&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Focus',
      ),
      SoundModel(
        id: '7',
        title: 'Deep Rest',
        subtitle: 'Delta wave induction',
        duration: '60 min',
        imageUrl:
            'https://images.unsplash.com/photo-1683041132892-0fe990b3afc3?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtb3VudGFpbiUyMGxhbmRzY2FwZSUyMHBlYWNlZnVsfGVufDF8fHx8MTc2Nzg5MTI3N3ww&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Sleep',
      ),
      SoundModel(
        id: '8',
        title: 'Energy Restore',
        subtitle: '963 Hz pineal activation',
        duration: '15 min',
        imageUrl:
            'https://images.unsplash.com/photo-1554424518-336ec861b705?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzcGElMjB3ZWxsbmVzcyUyMHJlbGF4fGVufDF8fHx8MTc2Nzg5MTI3OXww&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Balance',
      ),
    ];
  }
}
