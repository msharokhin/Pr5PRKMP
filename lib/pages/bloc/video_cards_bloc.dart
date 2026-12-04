import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../models/video_card.dart';
import '../../data/video_cards_repository.dart';

part 'video_cards_event.dart';
part 'video_cards_state.dart';

@injectable
class VideoCardsBloc extends Bloc<VideoCardsEvent, VideoCardsState> {
  final VideoCardsRepository repository;

  VideoCardsBloc(this.repository) : super(const VideoCardsInitial()) {
    on<LoadVideoCardsEvent>(_onLoadVideoCards);
  }

  Future<void> _onLoadVideoCards(
      LoadVideoCardsEvent event,
      Emitter<VideoCardsState> emit,
      ) async {
    emit(const VideoCardsLoading());
    try {
      // Загружаем данные из локальной БД SQLite через репозиторий
      final cards = await repository.fetchVideoCards();
      emit(VideoCardsLoaded(cards));
    } catch (e) {
      debugPrint('Ошибка загрузки видеокарт: $e');
      emit(const VideoCardsError('Не удалось загрузить каталог из БД'));
    }
  }
}