import 'package:injectable/injectable.dart';
import '../models/video_card.dart';
import 'video_card_database.dart';

@lazySingleton
class VideoCardsRepository {
  final AppDatabase _db;

  VideoCardsRepository(this._db);

  // Получаем все записи из таблицы БД и маппим их в доменную модель
  Future<List<VideoCard>> fetchVideoCards() async {
    final List<VideoCardRow> rows = await _db.select(_db.videoCards).get();
    return rows
        .map(
          (row) => VideoCard(
        id: row.id,
        title: row.title,
        shortDescription: row.shortDescription,
        fullDescription: row.fullDescription,
        image: row.image,
      ),
    )
        .toList();
  }
}