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

class CarWithoutConstructorDI {
  PetrolEngine pe = PetrolEngine();
  DeiselEngine de = DeiselEngine();
  ElectricEngine ee = ElectricEngine();
  void startPetrol() {
    pe.startEngine();
  }

  void startDeisel() {
    de.startEngine();
  }

  void startElectric() {
    ee.startEngine();
  }
}

void main() {
  CarWithoutConstructorDI()
    ..startPetrol()
    ..startDeisel()
    ..startElectric();
}
