import 'package:my_flutter_app/features/kiara/domain/repositories/kiara_repository.dart';

class GetTypingStatusUsecase {
  final KiaraRepository repository;

  GetTypingStatusUsecase(this.repository);

  Stream<bool> call() {
    return repository.getTypingStatus();
  }
}
