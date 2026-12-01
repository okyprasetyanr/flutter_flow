import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';
import 'package:flutter_flow/features/shared/footer/presentation/animation_bounce/animation_bounce.dart';
import 'package:flutter_flow/shared/style/text_size.dart';

class Footer extends StatefulWidget {
  const Footer({super.key});

  @override
  State<Footer> createState() => _FooterState();
}

class _FooterState extends State<Footer> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppPropertyColor.white,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: AnimationBounce(
                      onTap: () => (),
                      child: Column(
                        children: [
                          Icon(Icons.home, color: AppPropertyColor.primary),
                          Text("Dashboard", style: lv05TextStyle),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: AnimationBounce(
                      onTap: () => (),
                      child: Column(
                        children: [
                          Icon(
                            Icons.inventory_rounded,
                            color: AppPropertyColor.primary,
                          ),
                          Text("Transaction", style: lv05TextStyle),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            AnimationBounce(
              onTap: () => (),
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppPropertyColor.primary,
                ),
                child: Icon(Icons.add_rounded, color: AppPropertyColor.white),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: AnimationBounce(
                      onTap: () => (),
                      child: Column(
                        children: [
                          Icon(
                            Icons.trending_up_rounded,
                            color: AppPropertyColor.primary,
                          ),
                          Text("Statistic", style: lv05TextStyle),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: AnimationBounce(
                      onTap: () => (),
                      child: Column(
                        children: [
                          Icon(
                            Icons.more_horiz_rounded,
                            color: AppPropertyColor.primary,
                          ),
                          Text("Other", style: lv05TextStyle),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
