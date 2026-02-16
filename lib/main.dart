import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/splash_screen.dart';
import 'features/auth/view_model/auth_cubit.dart';
import 'features/notes/view_model/notes_cubit.dart';

/// Main entry point of the application
///
/// This app is for EDUCATIONAL purposes only - NO Firebase logic is implemented.
/// Students will add Firebase Authentication and Firestore operations later.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Provide Cubits at the app level so they're available to all screens
    return MultiBlocProvider(
      providers: [
        // Auth Cubit for authentication state
        BlocProvider(create: (context) => AuthCubit()),
        // Notes Cubit for notes management
        BlocProvider(create: (context) => NotesCubit()),
      ],
      child: MaterialApp(
        title: 'Firebase Notes Training',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),

        // TODO FOR STUDENTS:
        // After implementing Firebase:
        // 1. Initialize Firebase in main() before runApp()
        //    Example:
        //    void main() async {
        //      WidgetsFlutterBinding.ensureInitialized();
        //      await Firebase.initializeApp();
        //      runApp(const MyApp());
        //    }
        //
        // 2. Consider using named routes for easier navigation
        //    Example:
        //    routes: {
        //      '/splash': (context) => const SplashScreen(),
        //      '/login': (context) => const LoginScreen(),
        //      '/register': (context) => const RegisterScreen(),
        //      '/home': (context) => const HomeScreen(),
        //    },
      ),
    );
  }
}
