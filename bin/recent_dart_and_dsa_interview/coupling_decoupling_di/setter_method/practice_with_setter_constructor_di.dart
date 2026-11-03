// ===============================================================
// 🔹 SETTER DI
// ===============================================================
//
// Definition:
//   Providing a class its required objects (dependencies)
//   from outside, instead of creating them inside the class.
//
// This file:
//   Engine is passed later using a setter.
//   car.setEngine(engine)
//
// Interview:
//   "Setter DI means I create the object first, then I pass
//    the dependency using a method."
//
// ===============================================================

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
