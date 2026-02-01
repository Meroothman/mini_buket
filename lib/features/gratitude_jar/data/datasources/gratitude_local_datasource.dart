import 'package:hive_flutter/hive_flutter.dart';
import '../models/gratitude_note_model.dart';

abstract class GratitudeLocalDataSource {
  Future<List<GratitudeNoteModel>> getNotes();
  Future<void> saveNotes(List<GratitudeNoteModel> notes);
}

class GratitudeLocalDataSourceImpl implements GratitudeLocalDataSource {
  final Box _box;

  GratitudeLocalDataSourceImpl(this._box);

  @override
  Future<List<GratitudeNoteModel>> getNotes() async {
    final data = _box.get('notes', defaultValue: []);
    if (data is List) {
      return data.map((item) {
        if (item is Map) {
          final jsonMap = Map<String, dynamic>.from(item);
          return GratitudeNoteModel.fromJson(jsonMap);
        }
        // Handle legacy data format
        return GratitudeNoteModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          note: item.toString(),
          createdAt: DateTime.now(),
        );
      }).toList();
    }
    return [];
  }

  @override
  Future<void> saveNotes(List<GratitudeNoteModel> notes) async {
    final jsonList = notes.map((note) => note.toJson()).toList();
    await _box.put('notes', jsonList);
  }
}