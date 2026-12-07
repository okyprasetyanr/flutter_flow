// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_flow/core/services/response_wrapper/response_wrapper_remote.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';

class LoginRemote {
  final ResponseWrapperRemote responseWrapper;
  // final SupabaseClient supabaseClient;
  LoginRemote({required this.responseWrapper});

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final data = await responseWrapper.wrap(getData: () async {});
    devLog("Log LoginRemote: data: login: ${data.toString()}");
    return data;
  }

  Future<Map<String, dynamic>> getCompany({required String companyId}) async {
    final data = await responseWrapper.wrap(getData: () async {});
    devLog(
      "Log LoginRemote: data: company: ${data.toString()}, id: $companyId",
    );
    return data;
  }

  Future<Map<String, dynamic>> autoLogin() async {
    return {'': ''};
  }

  Future<void> logout() async {
    // await supabaseClient.auth.signOut();
  }
}
