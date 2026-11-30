import 'package:flutter_flow/features/dashboard/domain/model/model_saving_for.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';

List<ModelSavingFor> dummySavingFor() {
  return [
    ModelSavingFor(
      dreamName: "Mobil",
      dreamPrice: 200000000,
      dreamCollected: 200000000,
      percent: formatPercent(priceA: 200000000, priceB: 200000000),
      reach: true,
    ),
    ModelSavingFor(
      dreamName: "Motor",
      dreamPrice: 92000000,
      dreamCollected: 35000000,
      percent: formatPercent(priceA: 35000000, priceB: 92000000),
      reach: false,
    ),
  ];
}
