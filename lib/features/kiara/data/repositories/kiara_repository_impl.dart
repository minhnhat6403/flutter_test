import 'package:dartz/dartz.dart';
import 'package:my_flutter_app/core/errors/failures.dart';
import 'package:my_flutter_app/features/kiara/data/datasources/kiara_remote_data_source.dart';
import 'package:my_flutter_app/features/kiara/domain/entities/chat_message.dart';
import 'package:my_flutter_app/features/kiara/domain/repositories/kiara_repository.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';

class KiaraRepositoryImpl implements KiaraRepository {
  final KiaraRemoteDataSource remoteDataSource;

  KiaraRepositoryImpl({required this.remoteDataSource});

  @override
  Stream<List<ChatMessage>> getMessages() {
    return remoteDataSource.getMessages();
  }

  @override
  Stream<bool> getTypingStatus() {
    return remoteDataSource.getTypingStatus();
  }

  @override
  Future<void> sendMessage(String text) async {
    return await remoteDataSource.sendMessage(text);
  }

  @override
  void reset() {
    remoteDataSource.reset();
  }
  
  @override
  Future<Either<Failure, List<Sound>>> getSoundsRecommendations() async {
    try {
      final soundModels = await remoteDataSource.getSoundsRecommendations();
      final sounds = soundModels.map((model) => Sound.fromModel(model)).toList();
      return Right(sounds);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
