import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/gratitude_note.dart';
import '../../domain/usecases/add_note.dart';
import '../../domain/usecases/delete_note.dart';
import '../../domain/usecases/empty_jar.dart';
import '../../domain/usecases/get_notes.dart';
import 'gratitude_state.dart';

class GratitudeCubit extends Cubit<GratitudeState> {
  final GetNotes getNotes;
  final AddNote addNote;
  final DeleteNote deleteNote;
  final EmptyJar emptyJar;

  GratitudeCubit({
    required this.getNotes,
    required this.addNote,
    required this.deleteNote,
    required this.emptyJar,
  }) : super(GratitudeInitial());

  Future<void> loadNotes() async {
    try {
      emit(GratitudeLoading());
      final notes = await getNotes();
      emit(GratitudeLoaded(notes));
    } catch (e) {
      emit(GratitudeError(e.toString()));
    }
  }

  Future<void> createNote(String noteText) async {
    try {
      final note = GratitudeNote(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        note: noteText,
        createdAt: DateTime.now(),
      );
      await addNote(note);
      await loadNotes();
    } catch (e) {
      emit(GratitudeError(e.toString()));
    }
  }

  Future<void> removeNote(String id) async {
    try {
      await deleteNote(id);
      await loadNotes();
    } catch (e) {
      emit(GratitudeError(e.toString()));
    }
  }

  Future<void> clearJar() async {
    try {
      await emptyJar();
      await loadNotes();
    } catch (e) {
      emit(GratitudeError(e.toString()));
    }
  }
}