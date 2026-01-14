import 'package:dartz/dartz.dart';
import 'package:my_flutter_app/core/errors/failures.dart';
import 'package:my_flutter_app/features/kiara/domain/entities/chat_message.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';

abstract class KiaraRepository {
  Stream<List<ChatMessage>> getMessages();
  Stream<bool> getTypingStatus();
  Future<void> sendMessage(String text);
  Future<Either<Failure, List<Sound>>> getSoundsRecommendations();
  void reset();
}
