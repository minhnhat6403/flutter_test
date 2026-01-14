import 'package:dartz/dartz.dart';
import 'package:my_flutter_app/core/errors/failures.dart';
import 'package:my_flutter_app/features/sounds/data/datasources/sound_remote_data_sources.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound_category.dart';
import 'package:my_flutter_app/features/sounds/domain/repositories/sound_repository.dart';

class SoundRepositoryImpl implements SoundsRepository {
  final SoundRemoteDataSources remoteDataSource;

  SoundRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<SoundCategory>>> getCategories() async {
    try {
      final categoryModels = await remoteDataSource.getSoundCategories();
      final categories  = categoryModels.map((model) => SoundCategory.fromModel(model)).toList();
      return Right(categories );
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<Sound>>> getSounds(String category) async {
    try {
      final soundModels = await remoteDataSource.getSounds();
      final sounds = soundModels.map((model) => Sound.fromModel(model)).toList();
      return Right(sounds);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}