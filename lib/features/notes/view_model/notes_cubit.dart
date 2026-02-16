import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/note_model.dart';
import 'notes_state.dart';

/// Notes Cubit - UI State Management Only
///
/// This Cubit manages the UI state for notes screens.
/// It contains NO actual Firestore logic - students will implement that.
///
/// EDUCATIONAL PURPOSE:
/// Demonstrates Cubit pattern for CRUD operations at the UI level.
/// Students will replace dummy data with real Firestore operations.
class NotesCubit extends Cubit<NotesState> {
  NotesCubit() : super(const NotesLoading()) {
    _loadDummyNotes();
  }

  /// Load Dummy Notes - For UI demonstration only
  ///
  /// TODO FOR STUDENTS:
  /// Replace this with real Firestore data fetching:
  ///
  /// Future<void> loadNotes() async {
  ///   try {
  ///     emit(const NotesLoading());
  ///
  ///     final userId = FirebaseAuth.instance.currentUser!.uid;
  ///     final querySnapshot = await FirebaseFirestore.instance
  ///       .collection('notes')
  ///       .where('userId', isEqualTo: userId)
  ///       .orderBy('createdAt', descending: true)
  ///       .get();
  ///
  ///     final notes = querySnapshot.docs
  ///       .map((doc) => Note.fromFirestore(doc))
  ///       .toList();
  ///
  ///     emit(NotesLoaded(notes));
  ///   } catch (e) {
  ///     emit(NotesError('Failed to load notes: $e'));
  ///   }
  /// }
  ///
  /// OR use StreamBuilder for real-time updates:
  /// `Stream<List<Note>>` watchNotes() {
  ///   final userId = FirebaseAuth.instance.currentUser!.uid;
  ///   return FirebaseFirestore.instance
  ///     .collection('notes')
  ///     .where('userId', isEqualTo: userId)
  ///     .orderBy('createdAt', descending: true)
  ///     .snapshots()
  ///     .map((snapshot) => snapshot.docs.map((doc) => Note.fromFirestore(doc)).toList());
  /// }
  void _loadDummyNotes() {
    // Create 5 dummy notes for demonstration
    final dummyNotes = List.generate(5, (index) => Note.dummy(index));
    emit(NotesLoaded(dummyNotes));
  }

  /// Add Note - UI Only
  ///
  /// TODO FOR STUDENTS:
  /// Implement Firestore add operation:
  ///
  /// Future<void> addNote(String title, String content) async {
  ///   try {
  ///     // Get current notes to show during operation
  ///     final currentNotes = state is NotesLoaded ? (state as NotesLoaded).notes : `<Note>[]`;
  ///     emit(NotesOperationInProgress(currentNotes));
  ///
  ///     final userId = FirebaseAuth.instance.currentUser!.uid;
  ///     await FirebaseFirestore.instance.collection('notes').add({
  ///       'userId': userId,
  ///       'title': title,
  ///       'content': content,
  ///       'createdAt': FieldValue.serverTimestamp(),
  ///     });
  ///
  ///     // Reload notes after adding
  ///     await loadNotes();
  ///   } catch (e) {
  ///     emit(NotesError('Failed to add note: $e'));
  ///   }
  /// }
  Future<void> addNote(String title, String content) async {
    // Get current notes
    final currentNotes = state is NotesLoaded
        ? (state as NotesLoaded).notes
        : <Note>[];
    emit(NotesOperationInProgress(currentNotes));

    // Simulate a network delay
    await Future.delayed(const Duration(seconds: 1));

    // TODO: Replace with actual Firestore add operation
    // For now, just add a dummy note to the list
    final newNote = Note(
      id: 'note_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      content: content,
      createdAt: DateTime.now(),
    );

    final updatedNotes = [newNote, ...currentNotes];
    emit(NotesLoaded(updatedNotes));
  }

  /// Update Note - UI Only
  ///
  /// TODO FOR STUDENTS:
  /// Implement Firestore update operation:
  ///
  /// Future<void> updateNote(String noteId, String title, String content) async {
  ///   try {
  ///     final currentNotes = state is NotesLoaded ? (state as NotesLoaded).notes : `<Note>[]`;
  ///     emit(NotesOperationInProgress(currentNotes));
  ///
  ///     await FirebaseFirestore.instance
  ///       .collection('notes')
  ///       .doc(noteId)
  ///       .update({
  ///         'title': title,
  ///         'content': content,
  ///         'updatedAt': FieldValue.serverTimestamp(),
  ///       });
  ///
  ///     await loadNotes();
  ///   } catch (e) {
  ///     emit(NotesError('Failed to update note: $e'));
  ///   }
  /// }
  Future<void> updateNote(String noteId, String title, String content) async {
    final currentNotes = state is NotesLoaded
        ? (state as NotesLoaded).notes
        : <Note>[];
    emit(NotesOperationInProgress(currentNotes));

    // Simulate a network delay
    await Future.delayed(const Duration(seconds: 1));

    // TODO: Replace with actual Firestore update operation
    // For now, find and update the note in the dummy list
    final updatedNotes = currentNotes.map((note) {
      if (note.id == noteId) {
        return Note(
          id: noteId,
          title: title,
          content: content,
          createdAt: note.createdAt,
        );
      }
      return note;
    }).toList();

    emit(NotesLoaded(updatedNotes));
  }

  /// Delete Note - UI Only
  ///
  /// TODO FOR STUDENTS:
  /// Implement Firestore delete operation:
  ///
  /// Future<void> deleteNote(String noteId) async {
  ///   try {
  ///     final currentNotes = state is NotesLoaded ? (state as NotesLoaded).notes : `<Note>[]`;
  ///     emit(NotesOperationInProgress(currentNotes));
  ///
  ///     await FirebaseFirestore.instance
  ///       .collection('notes')
  ///       .doc(noteId)
  ///       .delete();
  ///
  ///     await loadNotes();
  ///   } catch (e) {
  ///     emit(NotesError('Failed to delete note: $e'));
  ///   }
  /// }
  Future<void> deleteNote(String noteId) async {
    final currentNotes = state is NotesLoaded
        ? (state as NotesLoaded).notes
        : <Note>[];
    emit(NotesOperationInProgress(currentNotes));

    // Simulate a network delay
    await Future.delayed(const Duration(seconds: 1));

    // TODO: Replace with actual Firestore delete operation
    // For now, just remove from the dummy list
    final updatedNotes = currentNotes
        .where((note) => note.id != noteId)
        .toList();
    emit(NotesLoaded(updatedNotes));
  }
}
