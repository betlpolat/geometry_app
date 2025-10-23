import 'dart:math';
import 'geometry.dart';
import '../utils/math_util.dart';

class Triangle extends Geometry {
  Point p1, p2, p3;

  Triangle(this.p1, this.p2, this.p3)
      : super(Point(
          (p1.x + p2.x + p3.x) / 3,
          (p1.y + p2.y + p3.y) / 3,
        ));

  @override
  Point findMidpoint() => center;

  @override
  double length() {
    double side1 = MathUtils.distance(p1, p2);
    double side2 = MathUtils.distance(p2, p3);
    double side3 = MathUtils.distance(p3, p1);
    return side1 + side2 + side3;
  }

  @override
  double area() {
    return (p1.x * (p2.y - p3.y) + p2.x * (p3.y - p1.y) + p3.x * (p1.y - p2.y)).abs() / 2;
  }
}
