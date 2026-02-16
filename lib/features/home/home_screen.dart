import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../notes/view/notes_list_screen.dart';
import '../notes/view/add_edit_note_screen.dart';
import '../auth/view_model/auth_cubit.dart';
import '../auth/view_model/auth_state.dart';

/// Home Screen
///
/// Main screen showing the list of notes with logout functionality.
/// This is UI only - students will implement Firebase logout in the Cubit.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _handleLogout(BuildContext context) {
    context.read<AuthCubit>().logout();

    // TODO FOR STUDENTS:
    // After implementing Firebase logout in AuthCubit:
    // 1. Use BlocListener to listen for AuthInitial state
    // 2. Navigate to LoginScreen when logout succeeds
    // Example:
    // `BlocListener<AuthCubit, AuthState>`(
    //   listener: (context, state) {
    //     if (state is AuthInitial) {
    //       Navigator.pushReplacementNamed(context, '/login');
    //     } else if (state is AuthError) {
    //       ScaffoldMessenger.of(context).showSnackBar(
    //         SnackBar(content: Text(state.message)),
    //       );
    //     }
    //   },
    //   child: ...
    // )
  }

  void _handleAddNote(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddEditNoteScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Notes'),
        actions: [
          BlocBuilder<AuthCubit, AuthState>(
            builder: (context, state) {
              return IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () => _handleLogout(context),
                tooltip: 'Logout',
              );
            },
          ),
        ],
      ),
      body: const NotesListScreen(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _handleAddNote(context),
        tooltip: 'Add Note',
        child: const Icon(Icons.add),
      ),
    );
  }
}
