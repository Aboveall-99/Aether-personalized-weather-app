

import 'dart:ui';
import 'package:flutter/material.dart';
import 'dart:math';




class LocationIcon extends StatelessWidget {
  const LocationIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 0, 20, 0),
      child: Container(
        decoration: BoxDecoration(
            color: Color.fromRGBO(176, 223, 241, 1),
            shape: BoxShape.circle,
            border: Border.all(
                color: Color.fromRGBO(176, 223, 241, 1),
                width: 4
            )
        ),
        child: Icon(
          Icons.location_on_outlined,
          size: 25,
        ),
      ),
    );
  }
}


class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    required this.radius
  });
  final Widget child;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Container(
            margin: EdgeInsets.fromLTRB(10, 0, 10, 0),
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.all(
                Radius.circular(radius),
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.35),
                width: 1.0,
              ),
            ),
            child: child
          ),
        ),
      ),
    );
  }
}

class SunIconGradient extends StatelessWidget {
  const SunIconGradient({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(248, 179, 60,0.3),
            blurRadius: 18,
            spreadRadius: 10,
            offset: const Offset(0, -40),
          ),
        ],
      ),
      child: ShaderMask(
        shaderCallback: (Rect bounds) {
          return LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color.fromRGBO(248, 179, 60,1), Color.fromRGBO(248, 179, 60,1)],
          ).createShader(bounds);
        },
        child: ExactHaloSunIcon()
      ),
    );
  }
}


class ExactHaloSunIcon extends StatelessWidget {
  final double size;
  const ExactHaloSunIcon({super.key, this.size = 70});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _HaloSunPainter(),
    );
  }
}

class _HaloSunPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.28; // Center circle ratio

    // Yellow-orange gradient paint
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color.fromRGBO(248, 179, 60,0.45), Color.fromRGBO(248, 179, 60,0.9)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    // 1. Draw central disc
    canvas.drawCircle(center, radius, paint);

    // 2. Draw 8 stumpy rounded rays
    final rayLength = size.width * 0.12;
    final rayWidth = size.width * 0.08;
    final rayOffset = radius + (size.width * 0.08); // Gap from center

    for (int i = 0; i < 8; i++) {
      final angle = i * (pi / 4); // 45 degrees
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);

      final rayRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(-rayWidth / 2, -rayOffset - rayLength, rayWidth, rayLength),
        Radius.circular(rayWidth / 2),
      );

      canvas.drawRRect(rayRect, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


class NavigatorButton extends StatelessWidget {
  const NavigatorButton({
    super.key,
    required this.child,
    required this.onTap
  });
  final Widget child;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: (){
          onTap.call();
        },
        child: child
    );
  }
}

class NoThumbShape extends SliderComponentShape {
  const NoThumbShape();

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => Size.zero;

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        required bool isDiscrete,
        required TextPainter labelPainter,
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required TextDirection textDirection,
        required double value,
        required double textScaleFactor,
        required Size sizeWithOverflow,
      }) {
  }
}