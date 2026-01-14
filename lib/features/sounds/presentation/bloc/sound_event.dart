import 'package:equatable/equatable.dart';

abstract class SoundEvent extends Equatable {
  const SoundEvent();

  @override
  List<Object?> get props => [];
}

class LoadAllDataEvent extends SoundEvent {
  const LoadAllDataEvent();

  @override
  List<Object?> get props => [];
}

class SelectCategoryEvent extends SoundEvent {
  final String categoryName;

  const SelectCategoryEvent(this.categoryName);

  @override
  List<Object?> get props => [categoryName];
}
