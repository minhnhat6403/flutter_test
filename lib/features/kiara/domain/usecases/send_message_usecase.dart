import 'package:my_flutter_app/features/kiara/domain/repositories/kiara_repository.dart';

class SendMessageUsecase {
  final KiaraRepository repository;

  SendMessageUsecase(this.repository);

  Future<void> call(String text) async {
    return await repository.sendMessage(text);
  }
}
