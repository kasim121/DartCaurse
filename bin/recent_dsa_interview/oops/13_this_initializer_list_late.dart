// this, initializer lists, and late
// `this` refers to the current instance. An initializer list runs before the
// constructor body and can initialize final fields. `late` delays initialization
// until before the value is first read; reading too early causes a runtime error.
class Rectangle {
  final double width;
  final double height;
  final double area;
  Rectangle(this.width, this.height) : area = width * height {
    if (width <= 0 || height <= 0) {
      throw ArgumentError('Dimensions must be positive');
    }
  }
}
class Profile {
  late final String displayName;
  void load() { displayName = 'Kasim'; }
}
void main() {
  print(Rectangle(4, 5).area);
  final p = Profile();
  p.load();
  print(p.displayName);
}
