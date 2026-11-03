// ===============================================================
// 🔹 WITHOUT CONSTRUCTOR DI
// ===============================================================
//
// Definition of DI:
//   Providing a class its required objects (dependencies)
//   from outside, instead of creating them inside the class.
//
// This file (NO DI):
//   Car creates Petrol / Diesel / Electric inside itself.
//   Hard to change. Hard to test.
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
    debugPrint("deisel engine started");
  }
}

class ElectricEngine implements Engine {
  @override
  void startEngine() {
    debugPrint("electric engine started");
  }
}

class CarWithoutConstructorDI {
  Engine pe = PetrolEngine();
  Engine de = DeiselEngine();
  Engine ee = ElectricEngine();

  void startPetrol() {
    pe.startEngine();
  }

  void startDeisel() {
    de.startEngine();
  }

  void startElectric() {
    de.startEngine();
  }
}

void main() {
  CarWithoutConstructorDI()
    ..startPetrol()
    ..startDeisel()
    ..startElectric();
}
