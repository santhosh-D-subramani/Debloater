import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:material_new_shapes/material_new_shapes.dart';

/// Fills a [RoundedPolygon] (e.g. from [MaterialShapes]) scaled to, and
/// centered in, the paint area, optionally turning with [turns]
/// (0..1 = one full revolution).
class ShapePainter extends CustomPainter {
  ShapePainter({
    required this.polygon,
    required this.color,
    this.turns,
  }) : super(repaint: turns);

  final RoundedPolygon polygon;
  final Color color;
  final Animation<double>? turns;

  @override
  void paint(Canvas canvas, Size size) {
    // Polygons from MaterialShapes are normalized; scale to the box, then
    // re-center on the box (same approach as the expressive loader).
    final scaled = polygon.toPath().transform(
          Matrix4.diagonal3Values(size.width, size.height, 1).storage,
        );
    final path = scaled.shift(
      Offset(size.width / 2, size.height / 2) - scaled.getBounds().center,
    );

    final angle = (turns?.value ?? 0) * 2 * math.pi;
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..rotate(angle)
      ..translate(-size.width / 2, -size.height / 2)
      ..drawPath(
        path,
        Paint()
          ..style = PaintingStyle.fill
          ..color = color,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(ShapePainter old) =>
      old.polygon != polygon || old.color != color;
}

/// A [size]-square filled expressive shape with [child] centered on it.
class ExpressiveShape extends StatelessWidget {
  const ExpressiveShape({
    super.key,
    required this.polygon,
    required this.color,
    required this.size,
    this.child,
  });

  final RoundedPolygon polygon;
  final Color color;
  final double size;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: ShapePainter(polygon: polygon, color: color),
        child: child == null ? null : Center(child: child),
      ),
    );
  }
}
