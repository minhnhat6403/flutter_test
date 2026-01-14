import 'package:equatable/equatable.dart';

abstract class KiaraEvent extends Equatable {
  const KiaraEvent();

  @override
  List<Object> get props => [];
}

class LoadMessagesEvent extends KiaraEvent {}

class SendMessageEvent extends KiaraEvent {
  final String text;

  const SendMessageEvent(this.text);

  @override
  List<Object> get props => [text];
}
