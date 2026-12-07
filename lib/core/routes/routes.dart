import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_flow/shared/enum/enum_status_state.dart';

final statusInit = EnumStatusState.loading;
final routes = {
  '': (context) => MultiRepositoryProvider(providers: [], child: SizedBox()),
  // '/${RoutesEnum.login}': (context) => MultiRepositoryProvider(
  //   providers: [
  //     RepositoryProvider<LoginRepository>(
  //       create: (context) => LoginRepositoryImp(
  //         notLogRepository: context.read<NotLogRepository>(),
  //         userRepository: context.read<UserRepository>(),
  //         userSession: context.read<UserSession>(),
  //         helper: context.read<CollectData>(),
  //         remote: context.read<RemoteServices>(),
  //         local: LoginLocal(localDatabase: context.read<LocalDatabase>()),
  //       ),
  //     ),
  //   ],

  //   child: BlocProvider(
  //     create: (context) =>
  //         LoginBloc(context.read<LoginRepository>())
  //           ..add(LoginEventAutoLogin()),
  //     child: LoginPage(),
  //   ),
  // ),
};
