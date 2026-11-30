import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_flow/core/app_properties/app_properties.dart';

class LoginDecoration extends StatelessWidget {
  const LoginDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          bottom: -50,
          left: 290,
          child: Transform.rotate(
            angle: 30 * math.pi / 180,
            child: Container(
              height: 300,
              width: 300,
              decoration: BoxDecoration(
                color: AppPropertyColor.primaryLight2.withValues(alpha: 0.6),
                borderRadius: BorderRadius.all(Radius.circular(40)),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 20,
          left: 250,
          child: Transform.rotate(
            angle: 50 * math.pi / 180,
            child: Container(
              height: 300,
              width: 400,
              decoration: BoxDecoration(
                color: AppPropertyColor.primaryLight2,
                borderRadius: BorderRadius.all(Radius.circular(80)),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 50,
          left: 200,
          child: Transform.rotate(
            angle: 70 * math.pi / 180,
            child: Container(
              height: 300,
              width: 600,
              decoration: BoxDecoration(
                color: AppPropertyColor.primary,
                borderRadius: BorderRadius.all(Radius.circular(100)),
              ),
            ),
          ),
        ),

        Positioned(
          top: -50,
          left: -90,
          child: Transform.rotate(
            angle: 30 * math.pi / 180,
            child: Container(
              height: 300,
              width: 300,
              decoration: BoxDecoration(
                color: AppPropertyColor.primaryLight1.withValues(alpha: 0.6),
                borderRadius: BorderRadius.all(Radius.circular(40)),
              ),
            ),
          ),
        ),
        Positioned(
          top: 20,
          left: -100,
          child: Transform.rotate(
            angle: 50 * math.pi / 180,
            child: Container(
              height: 300,
              width: 400,
              decoration: BoxDecoration(
                color: AppPropertyColor.primaryLight3,
                borderRadius: BorderRadius.all(Radius.circular(80)),
              ),
            ),
          ),
        ),
        Positioned(
          top: 50,
          left: -250,
          child: Transform.rotate(
            angle: 70 * math.pi / 180,
            child: Container(
              height: 300,
              width: 600,
              decoration: BoxDecoration(
                color: AppPropertyColor.primaryLight2,
                borderRadius: BorderRadius.all(Radius.circular(100)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
