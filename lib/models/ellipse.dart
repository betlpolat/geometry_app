import 'dart:math';
import 'geometry.dart';
import '../utils/math_util.dart';

class Ellipse extends Geometry {
  final Point p1; // left end of the horizontal axis
  final Point p2; // right end of the horizontal axis
  final double verticalAxis; // vertical axis

  Ellipse(this.p1, this.p2, this.verticalAxis) : super(Point((p1.x + p2.x) / 2, (p1.y + p2.y) / 2));

  @override
  Point findMidpoint() => center;

  @override
  double length() {
    return pi *
        (3 * (horizontalAxis + verticalAxis) -
            sqrt((3 * horizontalAxis + verticalAxis) * (horizontalAxis + 3 * verticalAxis)));
  }

  double get horizontalAxis => MathUtils.distance(p1, p2) / 2;
  @override
  double area() => pi * horizontalAxis * verticalAxis;
}
