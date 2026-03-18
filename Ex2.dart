import 'dart:math';

abstract class Shape {
  double area();
  String describe();
}


class Circle extends Shape {
  double r;

  Circle(this.r);

  @override
  double area() {
    return pi * r * r;
  }

  @override
  String describe() {
    return "Circle (r=$r): area = ${area().toStringAsFixed(2)}";
  }
}
class Rectangle extends Shape {
  double w, h;
  Rectangle(this.w, this.h);
  @override
  double area() {
    return w * h;
  }
  @override
  String describe() {
    return "Rectangle (${w}x${h}): area = ${area()}";
  }
}
class Triangle extends Shape {
  double b, h;

  Triangle(this.b, this.h);
  @override
  double area() {
    return 0.5 * b * h;
  }

  @override
  String describe() {
    return "Triangle (b=$b, h=$h): area = ${area()}";
  }
}

void main() {
  List<Shape> shapes = [
    Circle(5),
    Rectangle(4, 6),
    Triangle(3, 8)
  ];
  for (var shape in shapes) {
    print(shape.describe());
  }
}