import 'package:dartz/dartz.dart';
import 'package:my_flutter_app/core/errors/failures.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound_data.dart';
import 'package:my_flutter_app/features/sounds/domain/repositories/sound_repository.dart';

class GetSoundUsecase {
  final SoundsRepository repository;

  GetSoundUsecase(this.repository);

  Future<Either<Failure, SoundData>> call() async {
    final categoriesResult = await repository.getCategories();
    final soundsResult = await repository.getSounds('All');

    return categoriesResult.fold(
      (failure) => Left(failure),
      (categories) => soundsResult.fold(
        (failure) => Left(failure),
        (sounds) => Right(SoundData(categories: categories, sounds: sounds)),
      ),
    );
  }
}
