import 'package:flutter/material.dart';

// ============================================================
// 1. CONSTRUCTOR INJECTION
// ============================================================

// ❌ WITHOUT DI
class PetrolEngine {
  void startEngine() {
    debugPrint("Petrol engine started");
  }
}

class CarWithoutConstructorDI {
  // Car creates its own dependency
  final PetrolEngine engine = PetrolEngine();

  void start() {
    engine.startEngine();
  }
}


// ✅ WITH DI - Constructor Injection

class CarWithConstructorDI {
  final PetrolEngine engine;

  // Dependency is injected through constructor
  CarWithConstructorDI(this.engine);

  void start() {
    engine.startEngine();
  }
}


// ============================================================
// 2. SETTER INJECTION
// ============================================================

// ❌ WITHOUT DI

class CarWithoutSetterDI {
  final PetrolEngine engine = PetrolEngine();

  void start() {
    engine.startEngine();
  }
}


// ✅ WITH DI - Setter Injection

class CarWithSetterDI {
  late PetrolEngine engine;

  // Dependency is injected through setter/method
  void setEngine(PetrolEngine engine) {
    this.engine = engine;
  }

  void start() {
    engine.startEngine();
  }
}


// ============================================================
// 3. METHOD INJECTION
// ============================================================

// ❌ WITHOUT DI

class CarWithoutMethodDI {
  final PetrolEngine engine = PetrolEngine();

  void start() {
    engine.startEngine();
  }
}


// ✅ WITH DI - Method Injection

class CarWithMethodDI {
  // Dependency is passed directly to the method
  void start(PetrolEngine engine) {
    engine.startEngine();
  }
}


// ============================================================
// MAIN
// ============================================================

void main() {

  // ==========================================================
  // 1. CONSTRUCTOR INJECTION
  // ==========================================================

  // ❌ Without DI
  final car1 = CarWithoutConstructorDI();
  car1.start();

  // ✅ With DI
  final engine1 = PetrolEngine();
  final car2 = CarWithConstructorDI(engine1);
  car2.start();


  // ==========================================================
  // 2. SETTER INJECTION
  // ==========================================================

  // ❌ Without DI
  final car3 = CarWithoutSetterDI();
  car3.start();

  // ✅ With DI
  final car4 = CarWithSetterDI();

  final engine2 = PetrolEngine();
  car4.setEngine(engine2);

  car4.start();


  // ==========================================================
  // 3. METHOD INJECTION
  // ==========================================================

  // ❌ Without DI
  final car5 = CarWithoutMethodDI();
  car5.start();

  // ✅ With DI
  final car6 = CarWithMethodDI();

  final engine3 = PetrolEngine();
  car6.start(engine3);
}
