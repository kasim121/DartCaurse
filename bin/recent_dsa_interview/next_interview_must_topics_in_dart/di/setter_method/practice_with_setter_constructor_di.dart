import 'package:flutter/material.dart';

abstract class Engine {
  void startEngine();
}

class PetrolEngine implements Engine {
  @override
  void startEngine() {
    debugPrint("Start Petrol Engine");
  }
}

class DeiselEngine implements Engine {
  @override
  void startEngine() {
    debugPrint("Start Deisel Engine");
  }
}

class ElectricEngine implements Engine {
  @override
  void startEngine() {
    debugPrint("Start Petrol Engine");
  }
}

class CarWithSetterConstructorDI {
  late Engine engine;
  void setEngine(Engine engine) {
    this.engine = engine;
  }

  void startEngine() {
    engine.startEngine();
  }
}

void main() {
  var pe = PetrolEngine();
  var car = CarWithSetterConstructorDI();
  car.setEngine(pe);

  var de = DeiselEngine();
  car.setEngine(de);

  var ee = ElectricEngine();
  car.setEngine(ee);
}
