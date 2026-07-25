import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<LoginSubmitted>((event, emit) async {
      if (event.email.isEmpty || !event.email.contains('@')) {
        emit(AuthError('Enter a valid email'));
        return;
      }
      if (event.password.length < 6) {
        emit(AuthError('Password must be at least 6 characters'));
        return;
      }
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 1));
      emit(Authenticated(event.email));
    });

    on<Logout>((event, emit) {
      emit(AuthInitial());
    });
  }
}
