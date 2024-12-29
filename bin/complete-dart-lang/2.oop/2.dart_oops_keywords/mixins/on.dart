class Vehicle {
  void move() => print("Vehicle is moving");
}

class Car extends Vehicle {}

mixin FuelMixin on Car {
  void refuel() => print("Car is refueling");
}

class Sedan extends Car with FuelMixin {}

void main() {
  Sedan sedan = Sedan();
  sedan.move(); // Output: Vehicle is moving
  sedan.refuel(); // Output: Car is refueling
}
