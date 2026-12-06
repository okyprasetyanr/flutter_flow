import 'dart:convert';

import 'package:flutter_flow/features/login/domain/model/model_account.dart';
import 'package:flutter_flow/shared/enum/enum.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserSession {
  bool? autoLogin;
  ModelAccount? account;

  Future<bool> init() async {
    final pref = await SharedPreferences.getInstance();
    account = ModelAccount.fromJson(
      jsonDecode(pref.getString(EnumTableName.savedAccount.value) ?? ""),
    );
    return true;
  }

  ModelAccount getAccount() {
    return account!;
  }

  Future<void> clear() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove(EnumTableName.savedAccount.value);
    account = null;
  }
}
