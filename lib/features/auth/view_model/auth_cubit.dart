import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_state.dart';

/// Auth Cubit - UI State Management Only
///
/// This Cubit manages the UI state for authentication screens.
/// It contains NO actual Firebase logic - students will implement that.
///
/// EDUCATIONAL PURPOSE:
/// Demonstrates the Cubit pattern for state management.
/// Students will learn to emit different states based on auth operations.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthInitial());

  /// Login Method - UI Only
  ///
  /// TODO FOR STUDENTS:
  /// Implement Firebase email/password authentication:
  ///
  /// 1. Emit AuthLoading state
  /// 2. Try to sign in using FirebaseAuth:
  ///    await FirebaseAuth.instance.signInWithEmailAndPassword(
  ///      email: email,
  ///      password: password,
  ///    );
  /// 3. On success: Emit AuthSuccess state
  /// 4. On error: Emit AuthError state with error message
  ///
  /// Example implementation:
  /// try {
  ///   emit(const AuthLoading());
  ///   await FirebaseAuth.instance.signInWithEmailAndPassword(
  ///     email: email,
  ///     password: password,
  ///   );
  ///   emit(const AuthSuccess());
  /// } on FirebaseAuthException catch (e) {
  ///   emit(AuthError(e.message ?? 'Login failed'));
  /// } catch (e) {
  ///   emit(const AuthError('An unexpected error occurred'));
  /// }
  Future<void> login(String email, String password) async {
    emit(const AuthLoading());

    // Simulate a network delay
    await Future.delayed(const Duration(seconds: 2));

    // TODO: Replace this with actual Firebase login
    // For now, emit error to show students need to implement this
    emit(const AuthError('TODO: Implement Firebase login functionality'));
  }

  /// Register Method - UI Only
  ///
  /// TODO FOR STUDENTS:
  /// Implement Firebase user registration:
  ///
  /// 1. Emit AuthLoading state
  /// 2. Create user account with FirebaseAuth:
  ///    final userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
  ///      email: email,
  ///      password: password,
  ///    );
  /// 3. Save user data to Firestore:
  ///    await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
  ///      'name': name,
  ///      'email': email,
  ///      'createdAt': FieldValue.serverTimestamp(),
  ///    });
  /// 4. On success: Emit AuthSuccess state
  /// 5. On error: Emit AuthError state with error message
  ///
  /// Example implementation:
  /// try {
  ///   emit(const AuthLoading());
  ///
  ///   // Create user account
  ///   final userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
  ///     email: email,
  ///     password: password,
  ///   );
  ///
  ///   // Save user data to Firestore
  ///   await FirebaseFirestore.instance
  ///     .collection('users')
  ///     .doc(userCredential.user!.uid)
  ///     .set({
  ///       'name': name,
  ///       'email': email,
  ///       'createdAt': FieldValue.serverTimestamp(),
  ///     });
  ///
  ///   emit(const AuthSuccess());
  /// } on FirebaseAuthException catch (e) {
  ///   emit(AuthError(e.message ?? 'Registration failed'));
  /// } catch (e) {
  ///   emit(const AuthError('An unexpected error occurred'));
  /// }
  Future<void> register(String name, String email, String password) async {
    emit(const AuthLoading());

    // Simulate a network delay
    await Future.delayed(const Duration(seconds: 2));

    // TODO: Replace this with actual Firebase registration
    emit(
      const AuthError('TODO: Implement Firebase registration functionality'),
    );
  }

  /// Forgot Password Method - UI Only
  ///
  /// TODO FOR STUDENTS:
  /// Implement Firebase password reset:
  ///
  /// try {
  ///   emit(const AuthLoading());
  ///   await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
  ///   emit(const AuthSuccess());
  /// } on FirebaseAuthException catch (e) {
  ///   emit(AuthError(e.message ?? 'Password reset failed'));
  /// }
  Future<void> forgotPassword(String email) async {
    emit(const AuthLoading());

    await Future.delayed(const Duration(seconds: 1));

    // TODO: Implement Firebase password reset
    emit(const AuthError('TODO: Implement password reset functionality'));
  }

  /// Reset state to initial
  void resetState() {
    emit(const AuthInitial());
  }

  Future<void> logout() async {
    emit(const AuthLoading());

    await Future.delayed(const Duration(seconds: 1));

    // TODO: Implement Firebase logout
    emit(const AuthInitial());
  }
}
