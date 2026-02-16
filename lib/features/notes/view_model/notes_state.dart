import 'package:equatable/equatable.dart';
import '../model/note_model.dart';

/// Notes State Classes
///
/// These states represent the different UI states for notes management.
/// Students will trigger these states when implementing Firestore CRUD.
///
/// EDUCATIONAL PURPOSE:
/// Demonstrates state management with data in immutable state classes.
abstract class NotesState extends Equatable {
  const NotesState();

  @override
  List<Object?> get props => [];
}

/// Initial/Loading state - Fetching notes
class NotesLoading extends NotesState {
  const NotesLoading();
}

/// Loaded state - Notes fetched successfully
class NotesLoaded extends NotesState {
  final List<Note> notes;

  const NotesLoaded(this.notes);

  @override
  List<Object?> get props => [notes];
}

/// Error state - Failed to fetch or modify notes
class NotesError extends NotesState {
  final String message;

  const NotesError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Operation in progress state - Adding/Updating/Deleting a note
class NotesOperationInProgress extends NotesState {
  final List<Note> notes; // Keep current notes visible during operation

  const NotesOperationInProgress(this.notes);

  @override
  List<Object?> get props => [notes];
}
