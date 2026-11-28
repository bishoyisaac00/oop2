import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  GeometricObject({this.color = 'white', this.filled = false});

  @override
  String toString() {
    return 'GeometricObject: color = $color, filled = $filled';
  }
}

class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;

  Triangle({
    this.side1 = 1.0,
    this.side2 = 1.0,
    this.side3 = 1.0,
    super.color,
    super.filled,
  });

  double getArea() {
    double s = getPerimeter() / 2;
    return sqrt(s * (s - side1) * (s - side2) * (s - side3));
  }

  double getPerimeter() {
    return side1 + side2 + side3;
  }

  @override
  String toString() {
    return 'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
  }
}

class Rectangle extends GeometricObject {
  double height;
  double width;

  Rectangle({this.height = 1.0, this.width = 1.0, super.color, super.filled});

  double getArea() {
    return height * width;
  }

  double getPerimeter() {
    return 2 * (height + width);
  }

  @override
  String toString() {
    return 'Rectangle: height = $height, width = $width';
  }
}

void main() {
  var g1 = GeometricObject();
  var g2 = GeometricObject(color: 'red', filled: true);
  print(g1);
  print(g2);

  var t1 = Triangle();
  var t2 = Triangle(side1: 3, side2: 4, side3: 5, color: 'blue', filled: true);
  print(t1);
  print(t2);
  print('Area: ${t2.getArea()}');
  print('Perimeter: ${t2.getPerimeter()}');
  print('Color: ${t2.color}, Filled: ${t2.filled}');

  var r1 = Rectangle();
  var r2 = Rectangle(height: 4, width: 6, color: 'green', filled: true);
  print(r1);
  print(r2);
  print('Area: ${r2.getArea()}');
  print('Perimeter: ${r2.getPerimeter()}');
  print('Color: ${r2.color}, Filled: ${r2.filled}');
}
