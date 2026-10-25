// ===============================================================
// 🔹 CONSTRUCTOR DI
// ===============================================================
//
// Definition:
//   Providing a class its required objects (dependencies)
//   from outside, instead of creating them inside the class.
//
// This file:
//   Engine is passed in the constructor.
//   Car(this.engine)
//
// We inject the Engine object only.
// We do not inject startEngine() or normal variables.
//
// Interview:
//   "Constructor DI means I pass the dependency when I create
//    the object. Car does not create Engine itself."
//
// ===============================================================

import 'package:flutter/material.dart';

abstract class Engine {
  void startEngine();
}

class PetrolEngine implements Engine {
  @override
  void startEngine() {
    debugPrint("start petrol engine");
  }
}

class DeiselEngine implements Engine {
  @override
  void startEngine() {
    debugPrint("start deisel engine");
  }
}

class ElectricEngine implements Engine {
  @override
  void startEngine() {
    debugPrint("start electric engine");
  }
}

class CarWithConstructorDI {
  final Engine engine;
  CarWithConstructorDI(this.engine);
  void startEngine() {
    engine.startEngine();
  }
}

void main() {
  var petrolEngine = PetrolEngine();
  var petrolCar = CarWithConstructorDI(petrolEngine);
  petrolCar.startEngine();

  var deiselEngine = DeiselEngine();
  var deiselCar = CarWithConstructorDI(deiselEngine);
  deiselCar.startEngine();

  var electricEngine = ElectricEngine();
  var electricCar = CarWithConstructorDI(electricEngine);
  electricCar.startEngine();
}
