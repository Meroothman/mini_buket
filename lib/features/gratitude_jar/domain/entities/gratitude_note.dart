import 'package:equatable/equatable.dart';

class GratitudeNote extends Equatable {
  final String id;
  final String note;
  final DateTime createdAt;

  const GratitudeNote({
    required this.id,
    required this.note,
    required this.createdAt,
  });

  GratitudeNote copyWith({
    String? id,
    String? note,
    DateTime? createdAt,
  }) {
    return GratitudeNote(
      id: id ?? this.id,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, note, createdAt];
}