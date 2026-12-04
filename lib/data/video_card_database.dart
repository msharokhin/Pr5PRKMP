import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:injectable/injectable.dart';

part 'video_card_database.g.dart';

// Аннотация @DataClassName задает имя сгенерированного класса строки БД,
// чтобы избежать конфликта имен с нашей моделью VideoCard
@DataClassName('VideoCardRow')
class VideoCards extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get shortDescription => text()();
  TextColumn get fullDescription => text()();
  TextColumn get image => text()();
}

@lazySingleton
@DriftDatabase(tables: [VideoCards])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'video_cards_drift'));

  @override
  int get schemaVersion => 1;

  // Стратегия миграции: при первом создании БД заполняем её начальными данными
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await batch((batch) {
        batch.insertAll(videoCards, [
          VideoCardsCompanion.insert(
            title: 'NVIDIA GeForce RTX 5090',
            shortDescription: 'Флагман архитектуры Blackwell.',
            fullDescription:
            'Флагман новейшей архитектуры Blackwell. Оснащен 32 ГБ сверхбыстрой видеопамяти формата GDDR7. Обеспечивает абсолютное превосходство в 4K гейминге, генерации кадров и трассировке лучей следующего поколения.',
            image: 'assets/5090.jpg',
          ),
          VideoCardsCompanion.insert(
            title: 'NVIDIA GeForce RTX 4070',
            shortDescription: 'Оптимальное решение для 2K-гейминга.',
            fullDescription:
            'Сбалансированное решение для современных игр в разрешении 2K на архитектуре Ada Lovelace. Поддерживает технологии ИИ, DLSS 3.0 и аппаратную трассировку лучей при низком энергопотреблении.',
            image: 'assets/4070.jpg',
          ),
          VideoCardsCompanion.insert(
            title: 'AMD Radeon RX 7900 XTX',
            shortDescription: 'Топовый ускоритель на чиплетах RDNA 3.',
            fullDescription:
            'Флагманский графический адаптер от AMD, построенный на революционной чиплетной архитектуре RDNA 3. Несет на борту 24 ГБ видеопамяти, обеспечивая колоссальную растровую производительность.',
            image: 'assets/7900.jpg',
          ),
          VideoCardsCompanion.insert(
            title: 'NVIDIA GeForce GTX 580',
            shortDescription: 'Легендарный представитель архитектуры Fermi.',
            fullDescription:
            'Исторический графический ускоритель на базе архитектуры Fermi. Классическое решение прошлых лет, заложившее фундаментальные основы параллельных вычислений в современных GPU.',
            image: 'assets/580.jpg',
          ),
        ]);
      });
    },
  );
}