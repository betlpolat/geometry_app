import 'dart:math';

class MathUtils {
  static double distance(Point a, Point b) {
    return sqrt(pow(a.x - b.x, 2) + pow(a.y - b.y, 2));
  }

  static double angleBetween(Point a, Point b) {
    num dx = b.x - a.x;
    num dy = b.y - a.y;
    return (atan2(dy, dx) * 180 / pi) > 0 ? (atan2(dy, dx) * 180 / pi) : (atan2(dy, dx) * 180 / pi) + 360;
  }
}
