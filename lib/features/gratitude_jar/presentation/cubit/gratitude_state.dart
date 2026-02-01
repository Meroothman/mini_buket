import 'package:equatable/equatable.dart';
import '../../domain/entities/gratitude_note.dart';

abstract class GratitudeState extends Equatable {
  const GratitudeState();

  @override
  List<Object?> get props => [];
}

class GratitudeInitial extends GratitudeState {}

class GratitudeLoading extends GratitudeState {}

class GratitudeLoaded extends GratitudeState {
  final List<GratitudeNote> notes;

  const GratitudeLoaded(this.notes);

  @override
  List<Object?> get props => [notes];
}

class GratitudeError extends GratitudeState {
  final String message;

  const GratitudeError(this.message);

  @override
  List<Object?> get props => [message];
}