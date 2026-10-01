// ===============================================================
// 🔹 2. ABSTRACTION
// ===============================================================
//
// Definition:
//   Hiding internal details and showing only what is needed.
//
// Easy meaning:
//   Show WHAT to do. Hide HOW it is done.
//
// PROOF (match each part below):
//
//   SHOWING ESSENTIAL DETAILS
//     abstract class Car { void start(); }
//     and the call: car.start()
//     Driver only needs start. That is the essential.
//
//   HIDING IMPLEMENTATION
//     _checkFuel() and _startEngine()
//     Driver cannot call these. That is the hidden HOW.
//
// Interview:
//   "I call start(). I do not see how the engine starts."
//
// ===============================================================

void main() {
  Car car = Honda();

  // ===== SHOWING ESSENTIAL DETAILS =====
  // Driver uses only this. This is WHAT.
  car.start();

  // ===== HIDING IMPLEMENTATION =====
  // Driver cannot do this. This is HOW.
  // car._checkFuel();
  // car._startEngine();
}

// ===== SHOWING ESSENTIAL DETAILS =====
// Only start() is public. No fuel. No engine.
abstract class Car {
  void start();
}

class Honda implements Car {
  @override
  void start() {
    _checkFuel();
    _startEngine();
    print("Car started");
  }

  // ===== HIDING IMPLEMENTATION =====
  // _ means private. Outside cannot call these.
  void _checkFuel() {
    print("Fuel checked");
  }

  void _startEngine() {
    print("Engine started");
  }
}
