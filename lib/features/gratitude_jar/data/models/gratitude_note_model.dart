import '../../domain/entities/gratitude_note.dart';

class GratitudeNoteModel extends GratitudeNote {
  const GratitudeNoteModel({
    required super.id,
    required super.note,
    required super.createdAt,
  });

  factory GratitudeNoteModel.fromJson(Map<String, dynamic> json) {
    return GratitudeNoteModel(
      id: json['id'] as String,
      note: json['note'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'note': note,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory GratitudeNoteModel.fromEntity(GratitudeNote note) {
    return GratitudeNoteModel(
      id: note.id,
      note: note.note,
      createdAt: note.createdAt,
    );
  }
}