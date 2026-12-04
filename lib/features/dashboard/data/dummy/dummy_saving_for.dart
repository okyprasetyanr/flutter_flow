import 'package:flutter_flow/features/dashboard/domain/model/model_saving_for.dart';
import 'package:flutter_flow/shared/helper/helper_common/helper_common.dart';

List<ModelSaving> dummySavingFor() {
  return [
    ModelSaving(
      id: "S-001",
      dreamName: "Mobil",
      dreamPrice: 200000000,
      dreamCollected: 200000000,
      percent: formatPercent(collected: 200000000, target: 200000000),
      reach: true,
    ),
    ModelSaving(
      id: "S-001",
      dreamName: "Motor",
      dreamPrice: 92000000,
      dreamCollected: 35000000,
      percent: formatPercent(collected: 35000000, target: 92000000),
      reach: false,
    ),
  ];
}
