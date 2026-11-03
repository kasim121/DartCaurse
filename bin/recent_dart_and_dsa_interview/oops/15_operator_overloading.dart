// Operator overloading
// Dart lets a class define selected operators. Use it when the operation is
// natural for the type, such as adding two points.
class Point {
  final int x, y;
  const Point(this.x, this.y);
  Point operator +(Point other) => Point(x + other.x, y + other.y);
  @override
  String toString() => 'Point($x, $y)';
}
void main() {
  print(const Point(2, 3) + const Point(4, 5));
}
