import 'dart:math';
import 'package:geometry_app/models/geometry.dart';

import 'models/line.dart';
import 'models/triangle.dart';
import 'models/rectangle.dart';
import 'models/ellipse.dart';

void main() {
  Geometry line = Line(Point(0, 0), Point(10, 3));
  Geometry rectangle = Rectangle(Point(0, 0), Point(3, 0), Point(3, 3), Point(0, 3));
  Geometry ellipse = Ellipse(Point(4, 2), Point(5, 0), 4);
  Geometry triangle = Triangle(Point(0, 0), Point(3, 0), Point(1.5, 3));

  //Line
  print("Line center: (${line.center.x}, ${line.center.y})");
  print("Line length: ${line.length()}");
  print("Line area: ${line.area()}");
  print("Distance between center of the line and the center of the ellipse: ${line.distanceTo(ellipse)}");
  print("Angle between center of the line and the center of the ellipse: ${line.angleTo(ellipse)}°");

  //Ellipse
  print("Ellipse center: (${ellipse.center.x}, ${ellipse.center.y})");
  print("Ellipse length: ${ellipse.length()}");
  print("Ellipse area: ${ellipse.area()}");
  print("Distance between center of the ellipse and the center of the triangle: ${ellipse.distanceTo(triangle)}");
  print("Angle between center of the ellipse and the center of the triangle: ${ellipse.angleTo(triangle)}°");

  //Triangle
  print("Triangle center: (${triangle.center.x}, ${triangle.center.y})");
  print("Triangle length: ${triangle.length()}");
  print("Triangle area: ${triangle.area()}");
  print("Distance between center of the triangle and the center of the rectangle: ${triangle.distanceTo(rectangle)}");
  print("Angle between center of the triangle and the center of the rectangle: ${triangle.angleTo(rectangle)}°");

  //Rectangle
  print("Rectangle center: (${rectangle.center.x}, ${rectangle.center.y})");
  print("Rectangle length: ${rectangle.length()}");
  print("Rectangle  area: ${rectangle.area()}");
  print("Distance between center of the rectangle and the center of the line: ${rectangle.distanceTo(line)}");
  print("Angle between center of the rectangle and the center of the line: ${rectangle.angleTo(line)}°");
}
