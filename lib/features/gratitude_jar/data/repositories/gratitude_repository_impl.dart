import '../../domain/entities/gratitude_note.dart';
import '../../domain/repositories/gratitude_repository.dart';
import '../datasources/gratitude_local_datasource.dart';
import '../models/gratitude_note_model.dart';

class GratitudeRepositoryImpl implements GratitudeRepository {
  final GratitudeLocalDataSource localDataSource;

  GratitudeRepositoryImpl(this.localDataSource);

  @override
  Future<List<GratitudeNote>> getNotes() async {
    return await localDataSource.getNotes();
  }

  @override
  Future<void> addNote(GratitudeNote note) async {
    final notes = await localDataSource.getNotes();
    notes.add(GratitudeNoteModel.fromEntity(note));
    await localDataSource.saveNotes(notes);
  }

  @override
  Future<void> deleteNote(String id) async {
    final notes = await localDataSource.getNotes();
    notes.removeWhere((note) => note.id == id);
    await localDataSource.saveNotes(notes);
  }

  @override
  Future<void> emptyJar() async {
    await localDataSource.saveNotes([]);
  }
}