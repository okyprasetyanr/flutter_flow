import 'dart:convert';

import 'package:flutter_flow/core/remote_service/remote_service.dart';
import 'package:flutter_flow/core/services/collector_data/collector_data.dart';
import 'package:flutter_flow/core/user_session/user_session.dart';
import 'package:flutter_flow/features/login/domain/enum/enum_account.dart';
import 'package:flutter_flow/features/login/domain/repository/login_repository.dart';
import 'package:flutter_flow/shared/enum/enum.dart';
import 'package:flutter_flow/shared/enum/enum_fetch_api.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginRepositoryImp implements LoginRepository {
  final CollectorData helper;
  final RemoteServices remote;
  final UserSession userSession;
  // final UserRepository userRepository;

  LoginRepositoryImp({
    required this.helper,
    required this.remote,
    required this.userSession,
    // required this.userRepository,
  });

  @override
  Future<Map<EnumFetchApiStatus, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final dataAccount = await helper.collectDataRemote(
      remoteFunc: () async =>
          await remote.loginRemote.login(email: email, password: password),
      localFunc: ({required dataToCache}) async => {},
      pageName: "Login",
    );

    if (dataAccount.containsKey(EnumFetchApiStatus.success)) {
      await _initData(dataAccount[EnumFetchApiStatus.success]);
    }

    return dataAccount;
  }

  Future<void> _initData(Map<String, dynamic> account) async {
    final dataCompany = await helper.collectDataRemote(
      remoteFunc: () async => await remote.loginRemote.getCompany(
        companyId: account[EnumAccount.accountId.value],
      ),
      localFunc: ({required dataToCache}) async => {},
      pageName: "Company",
    );

    if (!dataCompany.containsKey(EnumFetchApiStatus.success)) {
      return;
    }

    final pref = await SharedPreferences.getInstance();

    await pref.setString(EnumTableName.account.value, jsonEncode(account));

    await userSession.init();

    // userRepository.watchUser();
  }

  @override
  Future<bool> autoLogin() async {
    final dataAccount = await helper.collectDataRemote(
      remoteFunc: () async => await remote.loginRemote.autoLogin(),
      localFunc: ({required dataToCache}) async => {},
      pageName: "User",
    );

    devLog("Log LoginRepositoryImp: autoLogin: data: $dataAccount");
    if (!dataAccount.containsKey(EnumFetchApiStatus.success)) {
      return false;
    }

    await _initData(dataAccount[EnumFetchApiStatus.success]);

    return true;
  }
}
