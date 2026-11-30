import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/shared/style/text_size.dart';
import 'package:wave/wave.dart';

class Header extends StatefulWidget {
  const Header({super.key});

  @override
  State<Header> createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      elevation: 4,
      child: Stack(
        children: [
          Positioned.fill(
            child: WaveWidget(
              config: CustomConfig(
                gradients: [
                  [
                    AppPropertyColor.primary.withValues(alpha: 0.4),
                    AppPropertyColor.secondPrimary.withValues(alpha: 0.4),
                  ],
                  [
                    AppPropertyColor.primary.withValues(alpha: 0.6),
                    AppPropertyColor.secondPrimary.withValues(alpha: 0.6),
                  ],
                  [
                    AppPropertyColor.primary.withValues(alpha: 0.2),
                    AppPropertyColor.secondPrimary.withValues(alpha: 0.2),
                  ],
                ],
                durations: [5000, 3000, 4000],
                heightPercentages: [0.55, 0.60, 0.50],
                gradientBegin: Alignment.bottomLeft,
                gradientEnd: Alignment.topRight,
              ),
              waveAmplitude: 10,
              size: const Size(double.infinity, double.infinity),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    image: const DecorationImage(
                      image: AssetImage("assets/logo_only.png"),
                      fit: BoxFit.cover,
                    ),
                    shape: BoxShape.circle,
                    color: AppPropertyColor.primary,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  // Menghindari overflow jika layar HP kecil
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Halo, Oky 👋", style: lv2TextStyleBold),
                      Text(
                        "Semoga harimu menyenangkan!",
                        style: lv1TextStyleBold,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.notifications,
                  color: AppPropertyColor.secondPrimary,
                  size: 40,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
