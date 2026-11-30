import 'package:equatable/equatable.dart';

class ModelSavingFor with Equatable {
  final String dreamName;
  final double dreamPrice;
  final double dreamCollected;
  final double percent;
  final bool reach;

  ModelSavingFor({
    required this.dreamName,
    required this.dreamPrice,
    required this.dreamCollected,
    required this.percent,
    required this.reach,
  });

  ModelSavingFor copyWith(
    String? dreamName,
    double? dreamPrice,
    double? dreamCollected,
    double? percent,
    bool? reach,
  ) {
    return ModelSavingFor(
      dreamName: dreamName ?? this.dreamName,
      dreamPrice: dreamPrice ?? this.dreamPrice,
      dreamCollected: dreamCollected ?? this.dreamCollected,
      percent: percent ?? this.percent,
      reach: reach ?? this.reach,
    );
  }

  @override
  List<Object?> get props => [dreamName, dreamPrice, dreamCollected, reach];
}
