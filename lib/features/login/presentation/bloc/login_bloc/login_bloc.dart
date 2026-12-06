import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_flow/features/login/domain/repository/login_repository.dart';
import 'package:flutter_flow/features/login/presentation/bloc/login_event/logic_event.dart';
import 'package:flutter_flow/features/login/presentation/bloc/login_state/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository repo;
  LoginBloc(this.repo) : super(LoginStateInitial()) {
    on<LoginEventLogin>(_onLogin);
    on<LoginEventAutoLogin>(_onAutoLogin);
  }

  FutureOr<void> _onLogin(LoginEventLogin event, Emitter<LoginState> emit) {}

  FutureOr<void> _onAutoLogin(
    LoginEventAutoLogin event,
    Emitter<LoginState> emit,
  ) {}
}
