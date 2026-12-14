import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import 'package:light_dark_theme_toggle/src/painters/constants.dart';
import 'package:light_dark_theme_toggle/src/utils/get_radian.dart';

class HalfSunPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  const HalfSunPainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  double get progress => animation.value;

  @override
  void paint(Canvas canvas, Size size) {
    final (height, width) = (size.height, size.width);

    final center = Offset(width / 2, height / 2);

    canvas.save();
    canvas.translate(center.dx, center.dy);

    canvas.rotate(progress * math.pi);

    final rect = Rect.fromCenter(
      center: Offset.zero,
      width: width * squareSizeFactor,
      height: height * squareSizeFactor,
    );

    final rRect = RRect.fromRectAndRadius(
      rect,
      Radius.circular(width * squareSizeFactor * borderRadiusFactor),
    );

    final paint = Paint()
      ..color = color
      ..isAntiAlias = true
      ..style = PaintingStyle.fill;

    final arcRect = Rect.fromCenter(
      center: Offset.zero,
      width: size.width * 0.55,
      height: size.height * 0.55,
    );

    //rect 1
    canvas.drawPath(
      Path()
        ..addRRect(rRect)
        ..addArc(arcRect..shift(Offset.zero), -getRadian(90), getRadian(180))
        ..fillType = PathFillType.evenOdd,
      paint,
    );
    // rotate canvas 45 degrees
    canvas.rotate(getRadian(45));
    // rect 2
    canvas.drawPath(
      Path()
        ..addRRect(rRect)
        ..addArc(arcRect..shift(Offset.zero), -getRadian(135), getRadian(180))
        ..fillType = PathFillType.evenOdd,
      paint,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant HalfSunPainter oldDelegate) {
    return animation.value != oldDelegate.animation.value ||
        color != oldDelegate.color;
  }
}
