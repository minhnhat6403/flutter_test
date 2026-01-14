import 'package:my_flutter_app/features/kiara/domain/repositories/kiara_repository.dart';

class ResetChatUsecase {
  final KiaraRepository repository;

  ResetChatUsecase(this.repository);

  void call() {
    repository.reset();
  }
}
