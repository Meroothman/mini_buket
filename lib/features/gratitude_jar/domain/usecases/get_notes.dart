import '../entities/gratitude_note.dart';
import '../repositories/gratitude_repository.dart';

class GetNotes {
  final GratitudeRepository repository;

  GetNotes(this.repository);

  Future<List<GratitudeNote>> call() async {
    return await repository.getNotes();
  }
}
