import 'package:equatable/equatable.dart';

/// Auth State Classes
///
/// These states represent the different UI states for authentication.
/// Students will trigger these states when implementing Firebase Auth.
///
/// EDUCATIONAL PURPOSE:
/// Demonstrates state management with immutable state classes following bloc pattern.
abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Initial state - No auth action taken yet
class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Loading state - Auth operation in progress
class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Success state - Auth operation completed successfully
///
/// TODO FOR STUDENTS:
/// You might want to add user data here when implementing Firebase:
/// class AuthSuccess extends AuthState {
///   final User user;
///   const AuthSuccess(this.user);
///   @override
///   List<Object?> get props => [user];
/// }
class AuthSuccess extends AuthState {
  const AuthSuccess();
}

/// Error state - Auth operation failed
class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}
