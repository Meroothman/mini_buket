import '../entities/gratitude_note.dart';
import '../repositories/gratitude_repository.dart';

class AddNote {
  final GratitudeRepository repository;

  AddNote(this.repository);

  Future<void> call(GratitudeNote note) async {
    await repository.addNote(note);
  }
}
