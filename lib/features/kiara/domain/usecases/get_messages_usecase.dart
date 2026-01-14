import 'package:my_flutter_app/features/kiara/domain/entities/chat_message.dart';
import 'package:my_flutter_app/features/kiara/domain/repositories/kiara_repository.dart';

class GetMessagesUsecase {
  final KiaraRepository repository;

  GetMessagesUsecase(this.repository);

  Stream<List<ChatMessage>> call() {
    return repository.getMessages();
  }
}
