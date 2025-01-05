mixin Shape {
  void draw(); // Abstract method
}

class Circle implements Shape {
  @override
  void draw() {
    print("Drawing a circle");
  }
}

void main() {
  Circle circle = Circle();
  circle.draw(); // Output: Drawing a circle
}
