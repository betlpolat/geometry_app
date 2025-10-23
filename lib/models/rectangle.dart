import 'dart:math';
import 'geometry.dart';
import '../utils/math_util.dart';

class Rectangle extends Geometry {
  Point p1, p2, p3, p4;

  Rectangle(this.p1, this.p2, this.p3, this.p4)
      : super((Point((p1.x + p2.x + p3.x + p4.x) / 4, (p1.y + p2.y + p3.y + p4.y) / 4)));

  @override
  Point findMidpoint() => center;
  @override
  double length() {
    double width = MathUtils.distance(p1, p2);
    double height = MathUtils.distance(p2, p3);
    return 2 * (width + height);
  }

  @override
  double area() {
    double width = MathUtils.distance(p1, p2);
    double height = MathUtils.distance(p2, p3);
    return width * height;
  }
}
