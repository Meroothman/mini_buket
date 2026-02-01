import '../entities/gratitude_note.dart';

abstract class GratitudeRepository {
  Future<List<GratitudeNote>> getNotes();
  Future<void> addNote(GratitudeNote note);
  Future<void> deleteNote(String id);
  Future<void> emptyJar();
}