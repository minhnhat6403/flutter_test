import 'package:equatable/equatable.dart';
import 'package:my_flutter_app/features/kiara/domain/entities/chat_message.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';

abstract class KiaraState extends Equatable {
  const KiaraState();

  @override
  List<Object> get props => [];
}

class KiaraInitial extends KiaraState {}

class KiaraLoading extends KiaraState {}

class KiaraLoaded extends KiaraState {
  final List<ChatMessage> messages;
  final bool isTyping;
  final List<Sound> recommendations;

  const KiaraLoaded(
    this.messages, {
    this.isTyping = false,
    this.recommendations = const [],
  });

  @override
  List<Object> get props => [messages, isTyping, recommendations];
}

class KiaraError extends KiaraState {
  final String message;

  const KiaraError(this.message);

  @override
  List<Object> get props => [message];
}
