import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/get_messages_usecase.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/send_message_usecase.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/reset_chat_usecase.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/get_typing_status_usecase.dart';
import 'package:my_flutter_app/features/kiara/domain/usecases/get_sounds_recommendations_usecase.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';
import 'package:my_flutter_app/features/kiara/presentation/bloc/kiara_event.dart';
import 'package:my_flutter_app/features/kiara/presentation/bloc/kiara_state.dart';

class KiaraBloc extends Bloc<KiaraEvent, KiaraState> {
  final GetMessagesUsecase getMessagesUsecase;
  final SendMessageUsecase sendMessageUsecase;
  final ResetChatUsecase resetChatUsecase;
  final GetTypingStatusUsecase getTypingStatusUsecase;
  final GetSoundsRecommendationsUsecase getSoundsRecommendationsUsecase;

  KiaraBloc({
    required this.getMessagesUsecase,
    required this.sendMessageUsecase,
    required this.resetChatUsecase,
    required this.getTypingStatusUsecase,
    required this.getSoundsRecommendationsUsecase,
  }) : super(KiaraInitial()) {
    on<LoadMessagesEvent>(_onLoadMessages);
    on<SendMessageEvent>(_onSendMessage);
    on<_UpdateTypingEvent>(_onUpdateTyping);
  }

  Future<void> _onLoadMessages(
    LoadMessagesEvent event,
    Emitter<KiaraState> emit,
  ) async {
    resetChatUsecase(); // Reset chat on load

    // Start listening to typing status
    getTypingStatusUsecase().listen((isTyping) {
      add(_UpdateTypingEvent(isTyping));
    });

    // Fetch recommendations
    final recommendationsResult = await getSoundsRecommendationsUsecase();
    final recommendations = recommendationsResult.fold(
      (failure) => <Sound>[],
      (sounds) => sounds,
    );

    await emit.forEach(
      getMessagesUsecase(),
      onData: (messages) {
        final currentIsTyping = state is KiaraLoaded
            ? (state as KiaraLoaded).isTyping
            : false;
        return KiaraLoaded(
          messages,
          isTyping: currentIsTyping,
          recommendations: recommendations,
        );
      },
      onError: (error, stackTrace) =>
          const KiaraError("Failed to load messages"),
    );
  }

  void _onUpdateTyping(_UpdateTypingEvent event, Emitter<KiaraState> emit) {
    if (state is KiaraLoaded) {
      final currentState = state as KiaraLoaded;
      emit(
        KiaraLoaded(
          currentState.messages,
          isTyping: event.isTyping,
          recommendations: currentState.recommendations,
        ),
      );
    }
  }

  Future<void> _onSendMessage(
    SendMessageEvent event,
    Emitter<KiaraState> emit,
  ) async {
    try {
      await sendMessageUsecase(event.text);
    } catch (e) {
      emit(const KiaraError("Failed to send message"));
    }
  }
}

class _UpdateTypingEvent extends KiaraEvent {
  final bool isTyping;
  const _UpdateTypingEvent(this.isTyping);
  @override
  List<Object> get props => [isTyping];
}
