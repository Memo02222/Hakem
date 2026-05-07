import 'package:hive_flutter/hive_flutter.dart';

/// A manual TypeAdapter for Hive to avoid the build_runner dependency overhead.
class HistoryEntryAdapter extends TypeAdapter<HistoryEntryModel> {
  @override
  final int typeId = 0;

  @override
  HistoryEntryModel read(BinaryReader reader) {
    return HistoryEntryModel(
      figureName: reader.readString(),
      biography: reader.readString(),
      modelUsed: reader.readString(),
      createdAt: DateTime.parse(reader.readString()),
    );
  }

  @override
  void write(BinaryWriter writer, HistoryEntryModel obj) {
    writer.writeString(obj.figureName);
    writer.writeString(obj.biography);
    writer.writeString(obj.modelUsed);
    writer.writeString(obj.createdAt.toIso8601String());
  }
}

class HistoryEntryModel {
  final String figureName;
  final String biography;
  final String modelUsed;
  final DateTime createdAt;

  HistoryEntryModel({
    required this.figureName,
    required this.biography,
    required this.modelUsed,
    required this.createdAt,
  });

  HistoryEntryModel copyWith({
    String? figureName,
    String? biography,
    String? modelUsed,
    DateTime? createdAt,
  }) {
    return HistoryEntryModel(
      figureName: figureName ?? this.figureName,
      biography: biography ?? this.biography,
      modelUsed: modelUsed ?? this.modelUsed,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
