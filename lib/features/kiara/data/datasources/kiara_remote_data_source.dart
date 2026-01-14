import 'dart:async';
import 'package:my_flutter_app/features/kiara/data/model/chat_message_model.dart';
import 'package:my_flutter_app/features/kiara/domain/entities/chat_message.dart';
import 'package:my_flutter_app/features/sounds/data/model/sound_model.dart';

abstract class KiaraRemoteDataSource {
  Future<List<SoundModel>> getSoundsRecommendations();
  Stream<List<ChatMessageModel>> getMessages();
  Stream<bool> getTypingStatus();
  Future<void> sendMessage(String text);
  void reset();
}

class KiaraRemoteDataSourceImpl implements KiaraRemoteDataSource {
  final StreamController<List<ChatMessageModel>> _controller =
      StreamController<List<ChatMessageModel>>.broadcast();
  final StreamController<bool> _typingController =
      StreamController<bool>.broadcast();
  late List<ChatMessageModel> _messages;

  KiaraRemoteDataSourceImpl() {
    _initMessages();
    _typingController.add(false);
  }

  void _initMessages() {
    _messages = [
      ChatMessageModel(
        text:
            "Hello! I'm Kiara, your emotional wellness companion. I'm here to listen, support, and help you find balance. How are you feeling today?",
        sender: MessageSender.kiara,
        timestamp: DateTime.now(),
      ),
    ];
  }

  @override
  void reset() {
    _initMessages();
    _controller.add(List.from(_messages));
    _typingController.add(false);
  }

  @override
  Stream<List<ChatMessageModel>> getMessages() async* {
    yield List.from(_messages);
    yield* _controller.stream;
  }

  @override
  Stream<bool> getTypingStatus() {
    return _typingController.stream;
  }

  @override
  Future<void> sendMessage(String text) async {
    // Add user message
    _messages.add(
      ChatMessageModel(
        text: text,
        sender: MessageSender.user,
        timestamp: DateTime.now(),
      ),
    );
    _controller.add(List.from(_messages));

    // Simulate AI response
    _typingController.add(true);
    await Future.delayed(const Duration(milliseconds: 1500));
    _typingController.add(false);

    _messages.add(
      ChatMessageModel(
        text:
            "I hear you. Thank you for sharing that with me. What else is on your mind?",
        sender: MessageSender.kiara,
        timestamp: DateTime.now(),
      ),
    );
    _controller.add(List.from(_messages));
  }

  @override
  Future<List<SoundModel>> getSoundsRecommendations() async {
    return [
      SoundModel(
        id: '1',
        title: 'Deep Ocean Calm',
        subtitle: '8 tracks',
        duration: '30 min',
        imageUrl:
            'https://images.unsplash.com/photo-1581845912101-b79003f1b71e?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxwZWFjZWZ1bCUyMHdhdGVyJTIwb2NlYW58ZW58MXx8fHwxNzY3ODkxMjc2fDA&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Relax',
      ),
      SoundModel(
        id: '2',
        title: 'Morning Focus',
        subtitle: '6 tracks',
        duration: '20 min',
        imageUrl:
            'https://images.unsplash.com/photo-1606316279955-cd60d66bc8ab?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxzdW5zZXQlMjBza3klMjByZWxheGluZ3xlbnwxfHx8fDE3Njc4OTEyNzd8MA&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Focus',
      ),
      SoundModel(
        id: '3',
        title: 'Night Serenity',
        subtitle: '10 tracks',
        duration: '45 min',
        imageUrl:
            'https://images.unsplash.com/photo-1683041132892-0fe990b3afc3?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtb3VudGFpbiUyMGxhbmRzY2FwZSUyMHBlYWNlZnVsfGVufDF8fHx8MTc2Nzg5MTI3N3ww&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Sleep',
      ),
      SoundModel(
        id: '4',
        title: 'Chakra Balance',
        subtitle: '7 tracks',
        duration: '25 min',
        imageUrl:
            'https://images.unsplash.com/photo-1592895792095-85fa785192a9?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHx5b2dhJTIwbWVkaXRhdGlvbiUyMG1pbmRmdWxuZXNzfGVufDF8fHx8MTc2Nzg5MTI3OHww&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Balance',
      ),
      SoundModel(
        id: '5',
        title: 'Forest Meditation',
        subtitle: '9 tracks',
        duration: '35 min',
        imageUrl:
            'https://images.unsplash.com/photo-1591600843182-a5e1c8e48b2d?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxmb3Jlc3QlMjB0cmVlcyUyMHplbnxlbnwxfHx8fDE3Njc4Njk4NTV8MA&ixlib=rb-4.1.0&q=80&w=1080',
        category: 'Relax',
      ),
    ];
  }
}
