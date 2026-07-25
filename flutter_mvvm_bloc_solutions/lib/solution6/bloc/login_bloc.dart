import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>((event, emit) async {
      if (event.email.isEmpty || !event.email.contains('@')) {
        emit(LoginError('Enter a valid email'));
        return;
      }
      if (event.password.isEmpty || event.password.length < 6) {
        emit(LoginError('Password must be at least 6 characters'));
        return;
      }

      emit(LoginLoading());
      await Future.delayed(const Duration(seconds: 2));

      if (event.email == 'fail@test.com') {
        emit(LoginError('Login failed. Try again.'));
      } else {
        emit(LoginSuccess('Welcome back, ${event.email}!'));
      }
    });
  }
}
