import '../repositories/gratitude_repository.dart';

class EmptyJar {
  final GratitudeRepository repository;

  EmptyJar(this.repository);

  Future<void> call() async {
    await repository.emptyJar();
  }
}
