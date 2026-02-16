import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/features/notes/model/note_model.dart';
import '../../../core/widgets/note_card.dart';
import '../view_model/notes_cubit.dart';
import '../view_model/notes_state.dart';
import 'add_edit_note_screen.dart';

/// Notes List Screen
///
/// Displays a list of user's notes in a scrollable list.
/// This is UI only with dummy data - students will implement Firestore fetching.
class NotesListScreen extends StatelessWidget {
  const NotesListScreen({super.key});

  void _handleEditNote(
    BuildContext context,
    String noteId,
    String title,
    String content,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditNoteScreen(
          noteId: noteId,
          initialTitle: title,
          initialContent: content,
        ),
      ),
    );
  }

  void _handleDeleteNote(
    BuildContext context,
    String noteId,
    String noteTitle,
  ) {
    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Note'),
        content: Text('Are you sure you want to delete "$noteTitle"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Delete the note using the outer context
              context.read<NotesCubit>().deleteNote(noteId);
              Navigator.pop(dialogContext);

              // TODO FOR STUDENTS:
              // After implementing Firestore delete, you may want to:
              // 1. Show a success snackbar
              // 2. Handle any errors from the delete operation
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Note deleted (from dummy data)')),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotesCubit, NotesState>(
      builder: (context, state) {
        // Show loading indicator
        if (state is NotesLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        // Show error message
        if (state is NotesError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Theme.of(context).colorScheme.error,
                ),
                const SizedBox(height: 16),
                Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ],
            ),
          );
        }

        // Get notes from loaded or operation state
        final notes = state is NotesLoaded
            ? state.notes
            : state is NotesOperationInProgress
            ? state.notes
            : <Note>[];

        // Show empty state
        if (notes.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.note_add, size: 64, color: Colors.grey[400]),
                const SizedBox(height: 16),
                Text(
                  'No notes yet',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tap the + button to create your first note',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          );
        }

        // TODO FOR STUDENTS:
        // When implementing Firestore:
        // 1. Use BlocProvider to provide NotesCubit at app level
        // 2. Call notesCubit.loadNotes() when screen loads or use StreamBuilder
        // 3. Handle real-time updates with Firestore snapshots using a stream
        // Example with StreamBuilder and Cubit:
        // 1. Create a stream in NotesCubit that returns `Stream<List<Note>>`
        // 2. Use StreamBuilder in the view to rebuild on data changes
        // 3. Or use emit() to update state when stream emits new data

        // Show notes list
        return ListView.builder(
          padding: const EdgeInsets.only(
            top: 8,
            bottom: 80, // Extra padding for FAB
          ),
          itemCount: notes.length,
          itemBuilder: (context, index) {
            final note = notes[index];
            return NoteCard(
              note: note,
              onEdit: () =>
                  _handleEditNote(context, note.id, note.title, note.content),
              onDelete: () => _handleDeleteNote(context, note.id, note.title),
            );
          },
        );
      },
    );
  }
}
