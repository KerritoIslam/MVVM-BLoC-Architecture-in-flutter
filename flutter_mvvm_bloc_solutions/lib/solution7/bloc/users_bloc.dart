import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'users_event.dart';
import 'users_state.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  UsersBloc() : super(UsersLoading()) {
    on<FetchUsers>((event, emit) async {
      await _fetchUsers(emit);
    });

    on<RetryFetchUsers>((event, emit) async {
      await _fetchUsers(emit);
    });
  }

  Future<void> _fetchUsers(Emitter<UsersState> emit) async {
    emit(UsersLoading());
    await Future.delayed(const Duration(seconds: 2));

    final shouldFail = Random().nextBool();
    if (shouldFail) {
      emit(UsersError('Failed to load users. Tap retry to try again.'));
    } else {
      emit(UsersLoaded([
        'Alice Johnson',
        'Bob Smith',
        'Charlie Brown',
        'Diana Prince',
        'Eve Wilson',
      ]));
    }
  }
}
