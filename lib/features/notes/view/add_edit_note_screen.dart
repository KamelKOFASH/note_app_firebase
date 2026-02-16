import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/custom_button.dart';
import '../view_model/notes_cubit.dart';
import '../view_model/notes_state.dart';

/// Add/Edit Note Screen
///
/// Allows users to create a new note or edit an existing one.
/// This is UI only - students will implement Firestore add/update operations.
class AddEditNoteScreen extends StatefulWidget {
  final String? noteId;
  final String? initialTitle;
  final String? initialContent;

  const AddEditNoteScreen({
    super.key,
    this.noteId,
    this.initialTitle,
    this.initialContent,
  });

  @override
  State<AddEditNoteScreen> createState() => _AddEditNoteScreenState();
}

class _AddEditNoteScreenState extends State<AddEditNoteScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;

  bool get _isEditMode => widget.noteId != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.initialTitle ?? '');
    _contentController = TextEditingController(
      text: widget.initialContent ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (_formKey.currentState!.validate()) {
      final notesCubit = context.read<NotesCubit>();

      if (_isEditMode) {
        // Update existing note
        await notesCubit.updateNote(
          widget.noteId!,
          _titleController.text.trim(),
          _contentController.text.trim(),
        );
      } else {
        // Add new note
        await notesCubit.addNote(
          _titleController.text.trim(),
          _contentController.text.trim(),
        );
      }

      // TODO FOR STUDENTS:
      // After implementing Firestore operations:
      // 1. Listen to state changes using BlocListener
      // 2. Navigate back on NotesLoaded state (success)
      // 3. Show error SnackBar on NotesError state
      // Example:
      // Use BlocListener:
      // `BlocListener<NotesCubit, NotesState>`(
      //   listener: (context, state) {
      //     if (state is NotesLoaded) {
      //       Navigator.pop(context);
      //       ScaffoldMessenger.of(context).showSnackBar(
      //         SnackBar(content: Text(_isEditMode ? 'Note updated' : 'Note created')),
      //       );
      //     } else if (state is NotesError) {
      //       ScaffoldMessenger.of(context).showSnackBar(
      //         SnackBar(content: Text(state.message)),
      //       );
      //     }
      //   },
      //   child: ...
      // )

      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditMode
                ? 'Note updated (in dummy data)'
                : 'Note added (to dummy data)',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditMode ? 'Edit Note' : 'Add Note')),
      body: BlocBuilder<NotesCubit, NotesState>(
        builder: (context, state) {
          final isLoading = state is NotesOperationInProgress;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Title Field
                  CustomTextField(
                    controller: _titleController,
                    label: 'Title',
                    hint: 'Enter note title',
                    prefixIcon: Icons.title,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a title';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Content Field
                  CustomTextField(
                    controller: _contentController,
                    label: 'Content',
                    hint: 'Enter note content',
                    prefixIcon: Icons.notes,
                    maxLines: 10,
                    keyboardType: TextInputType.multiline,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter some content';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),

                  // Save Button
                  CustomButton(
                    text: _isEditMode ? 'Update Note' : 'Save Note',
                    onPressed: _handleSave,
                    isLoading: isLoading,
                  ),

                  // Educational Info
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.blue[200]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info_outline, color: Colors.blue[700]),
                            const SizedBox(width: 8),
                            Text(
                              'TODO for Students',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[900],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _isEditMode
                              ? '• Implement Firestore update in NotesCubit\n'
                                    '• Emit NotesLoaded state on success\n'
                                    '• Emit NotesError state on failure\n'
                                    '• Use BlocListener to navigate back'
                              : '• Implement Firestore add in NotesCubit\n'
                                    '• Include userId from Firebase Auth\n'
                                    '• Emit NotesLoaded state on success\n'
                                    '• Use BlocListener to navigate back',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blue[800],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
