import 'package:equatable/equatable.dart';
import 'package:flutter_flow/features/login/domain/enum/enum_account.dart';
import 'package:flutter_flow/shared/helper/helper_date/helper_date_convert/helper_date_convert.dart';

class ModelAccount with Equatable {
  final String accountId;
  final String accountName;
  final String accountEmail;
  final String pinHash;
  final DateTime createdAt;
  final DateTime updatedAt;

  ModelAccount({
    required this.accountId,
    required this.accountName,
    required this.accountEmail,
    required this.pinHash,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ModelAccount.fromJson(Map<String, dynamic> data) {
    return ModelAccount(
      accountId: data[EnumAccount.accountId.value],
      accountName: data[EnumAccount.accountName.value],
      accountEmail: data[EnumAccount.accountEmail.value],
      pinHash: data[EnumAccount.pinHash.value],
      createdAt: HelperDateConvert.toDateTime(
        data[EnumAccount.createdAt.value],
      ),
      updatedAt: HelperDateConvert.toDateTime(
        data[EnumAccount.updatedAt.value],
      ),
    );
  }

  static Map<String, dynamic> accountToJson(ModelAccount data) {
    return {
      EnumAccount.accountId.value: data.accountId,
      EnumAccount.accountName.value: data.accountName,
      EnumAccount.accountEmail.value: data.accountEmail,
      EnumAccount.pinHash.value: data.pinHash,
      EnumAccount.createdAt.value: data.createdAt,
      EnumAccount.updatedAt.value: data.updatedAt,
    };
  }

  ModelAccount copyWith(
    String? accountId,
    String? accountName,
    String? accountEmail,
    String? pinHash,
    DateTime? createdAt,
    DateTime? updatedAt,
  ) {
    return ModelAccount(
      accountId: accountId ?? this.accountId,
      accountName: accountName ?? this.accountName,
      accountEmail: accountEmail ?? this.accountEmail,
      pinHash: pinHash ?? this.pinHash,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    accountId,
    accountName,
    accountEmail,
    pinHash,
    createdAt,
    updatedAt,
  ];
}
