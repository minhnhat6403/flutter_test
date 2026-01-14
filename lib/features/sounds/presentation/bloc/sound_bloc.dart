import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/core/errors/failures.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';
import 'package:my_flutter_app/features/sounds/domain/usecases/sound_usecase.dart';
import 'sound_event.dart';
import 'sound_state.dart';

class SoundBloc extends Bloc<SoundEvent, SoundState> {
  final GetSoundUsecase getSoundUsecase;

  SoundBloc(this.getSoundUsecase) : super(SoundInitial()) {
    on<LoadAllDataEvent>(_onLoadAllData);
    on<SelectCategoryEvent>(_onSelectCategory);
  }

  void _onSelectCategory(SelectCategoryEvent event, Emitter<SoundState> emit) {
    if (state is SoundLoaded) {
      final currentState = state as SoundLoaded;
      emit(
        SoundLoaded(
          categories: currentState.categories,
          soundsByCategory: currentState.soundsByCategory,
          selectedCategory: event.categoryName,
        ),
      );
    }
  }

  Future<void> _onLoadAllData(
    LoadAllDataEvent event,
    Emitter<SoundState> emit,
  ) async {
    emit(SoundLoading());

    final result = await getSoundUsecase();

    result.fold((failure) => emit(SoundError(_mapFailureToMessage(failure))), (
      data,
    ) {
      final categories = data.categories;
      final soundsByCategory = <String, List<Sound>>{};

      // Always have an "All" category at the beginning
      soundsByCategory['All'] = data.sounds;

      for (var category in categories) {
        soundsByCategory[category.name] = data.sounds
            .where((s) => s.category == category.name)
            .toList();
      }

      emit(
        SoundLoaded(categories: categories, soundsByCategory: soundsByCategory),
      );
    });
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is ServerFailure) return "Server error occurred";
    return "Unexpected error";
  }
}
