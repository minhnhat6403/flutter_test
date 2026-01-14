import 'package:dartz/dartz.dart';
import 'package:my_flutter_app/core/errors/failures.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound_category.dart';

abstract class SoundsRepository {
  Future<Either<Failure, List<SoundCategory>>> getCategories();
  Future<Either<Failure, List<Sound>>> getSounds(String category);
}