import 'package:dartz/dartz.dart';
import 'package:my_flutter_app/core/errors/failures.dart';
import 'package:my_flutter_app/features/kiara/domain/repositories/kiara_repository.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';

class GetSoundsRecommendationsUsecase {
  final KiaraRepository repository;

  GetSoundsRecommendationsUsecase(this.repository);

  Future<Either<Failure, List<Sound>>> call() async {
    return await repository.getSoundsRecommendations();
  }
}
