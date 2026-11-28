// Abstract superclass: defines the expected behaviours (interface) of all shapes
abstract class Shape {
  String color;

  Shape(this.color);

  double getArea();

  @override
  String toString() {
    return 'Shape: color = $color';
  }
}

class Rectangle extends Shape {
  int length;
  int width;

  Rectangle(this.length, this.width, [super.color = 'white']);

  @override
  double getArea() {
    return (length * width).toDouble();
  }

  @override
  String toString() {
    return 'Rectangle: length = $length, width = $width, color = $color';
  }
}

class Triangle extends Shape {
  int base;
  int height;

  Triangle(this.base, this.height, [super.color = 'white']);

  @override
  double getArea() {
    return 0.5 * base * height;
  }

  @override
  String toString() {
    return 'Triangle: base = $base, height = $height, color = $color';
  }
}

void main() {
  List<Shape> shapes = [
    Rectangle(4, 5, 'red'),
    Triangle(6, 3, 'blue'),
    Rectangle(2, 7),
  ];

  for (Shape s in shapes) {
    print(s);
    print('Area = ${s.getArea()}');
    print('---');
  }
}
