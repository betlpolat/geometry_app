import 'dart:math';
import 'geometry.dart';
import '../utils/math_util.dart';

class Line extends Geometry {
  Point start;
  Point end;

  Line(this.start, this.end)
      : super(Point(
          (start.x + end.x) / 2,
          (start.y + end.y) / 2,
        ));

  @override
  Point findMidpoint() => Point((start.x + end.x) / 2, (start.y + end.y) / 2);

  @override
  double length() => MathUtils.distance(start, end);

  @override
  double area() => 0;
}
