import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:flutter_flow/features/shared/enum/icon_from_id.dart';
import 'package:flutter_flow/features/transaction/domain/enum/model_transaction.dart';
import 'package:flutter_flow/features/transaction/domain/enum/type_transaction.dart';
import 'package:flutter_flow/shared/helper/helper_color/helper_color.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';
import 'package:flutter_flow/shared/helper/helper_date/helper_date_convert/helper_date_convert.dart';

class ModelTransaction with Equatable {
  final String id;
  final String title;
  final String categoryName;
  final String idCategory;
  final double amount;
  final EnumTypeTransaction type;
  final EnumIconFromId iconId;
  final Color colorHex;
  final DateTime date;

  ModelTransaction({
    required this.id,
    required this.title,
    required this.categoryName,
    required this.idCategory,
    required this.amount,
    required this.type,
    required this.iconId,
    required this.colorHex,
    required this.date,
  });

  factory ModelTransaction.fromJson({required Map<String, dynamic> data}) {
    devLog(
      "ModelTransaction: data: date: ${HelperDateConvert.toDateTime(data[EnumModelTransaction.date.value])}",
    );
    return ModelTransaction(
      id: data[EnumModelTransaction.id.value],
      title: data[EnumModelTransaction.title.value],
      categoryName: data[EnumModelTransaction.categoryName.value],
      idCategory: data[EnumModelTransaction.categoryId.value],
      amount: data[EnumModelTransaction.amount.value],
      type: EnumTypeTransactionX.fromString(
        data[EnumModelTransaction.type.value],
      ),
      iconId: EnumIconFromIdX.fromServer(
        data[EnumModelTransaction.iconId.value],
      ),
      colorHex: HelperColor.parseHexColor(
        data[EnumModelTransaction.colorHex.value],
      ),
      date: HelperDateConvert.toDateTime(data[EnumModelTransaction.date.value]),
    );
  }

  ModelTransaction copyWith({
    String? id,
    String? title,
    String? category,
    String? idCategory,
    double? amount,
    EnumTypeTransaction? type,
    EnumIconFromId? iconId,
    Color? colorHex,
    DateTime? date,
  }) {
    return ModelTransaction(
      id: id ?? this.id,
      title: title ?? this.title,
      categoryName: category ?? this.categoryName,
      idCategory: idCategory ?? this.idCategory,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      iconId: iconId ?? this.iconId,
      colorHex: colorHex ?? this.colorHex,
      date: date ?? this.date,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    categoryName,
    idCategory,
    amount,
    type,
    iconId,
    colorHex,
    date,
  ];
}
