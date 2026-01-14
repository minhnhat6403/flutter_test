import 'package:equatable/equatable.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound_category.dart';

abstract class SoundState extends Equatable {
  @override
  List<Object?> get props => [];
}

class SoundInitial extends SoundState {}

class SoundLoading extends SoundState {}

class SoundLoaded extends SoundState {
  final List<SoundCategory> categories;
  final Map<String, List<Sound>> soundsByCategory;
  final String selectedCategory;

  SoundLoaded({
    required this.categories,
    required this.soundsByCategory,
    this.selectedCategory = 'All',
  });

  @override
  List<Object?> get props => [categories, soundsByCategory, selectedCategory];
}

class SoundError extends SoundState {
  final String message;

  SoundError(this.message);

  @override
  List<Object?> get props => [message];
}
