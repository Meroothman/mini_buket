import '../repositories/gratitude_repository.dart';

class DeleteNote {
  final GratitudeRepository repository;

  DeleteNote(this.repository);

  Future<void> call(String id) async {
    await repository.deleteNote(id);
  }
}
