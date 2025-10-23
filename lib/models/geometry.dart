import 'dart:math';

import '../utils/math_util.dart';

abstract class Geometry {
  Point center;

  Geometry(this.center);

  Point findMidpoint();
  double length();
  double area();
  double distanceTo(Geometry other) => MathUtils.distance(center, other.center);
  double angleTo(Geometry other) => MathUtils.angleBetween(center, other.center);
}
