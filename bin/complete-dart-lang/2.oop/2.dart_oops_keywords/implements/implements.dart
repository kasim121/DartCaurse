
/*
========================================================
IMPLEMENTS — EASY INTERVIEW VERSION
========================================================

CORE DEFINITION:

implements is used to force a class to follow
the same structure or rules.

It works like a contract.

If a class implements another class,
it MUST write all methods again.

implements does NOT reuse code.

It only takes:
- method structure
- rules/contract

NOT:
- method body
- implementation
- functionality

implements can work with:
1. abstract class
2. normal class

========================================================
IMPLEMENTS WITH ABSTRACT CLASS
========================================================
*/

abstract class Payment {

  void pay();

  void refund();
}

/*
UPIPayment MUST write all methods.
*/

class UPIPayment implements Payment {

  @override
  void pay() {

    print('UPI Payment Success');
  }

  @override
  void refund() {

    print('UPI Refund Success');
  }
}

/*
========================================================
MAIN FUNCTION — ABSTRACT CLASS
========================================================
*/

void main() {

  UPIPayment upi = UPIPayment();

  upi.pay();

  upi.refund();

  print('----------------');
}

/*
========================================================
OUTPUT
========================================================

UPI Payment Success
UPI Refund Success
*/






/*
========================================================
IMPLEMENTS WITH NORMAL CLASS
========================================================
*/

class Vehicle {

  void start() {

    print('Vehicle started');
  }
}

/*
Even though Vehicle already has start() method,
Car MUST rewrite it again.

Because:
implements does NOT reuse code.
*/

class Car implements Vehicle {

  @override
  void start() {

    print('Car started');
  }
}

/*
========================================================
MAIN FUNCTION — NORMAL CLASS
========================================================
*/

void main2() {

  Car car = Car();

  car.start();
}

/*
========================================================
OUTPUT
========================================================

Car started

========================================================
MOST IMPORTANT INTERVIEW DIFFERENCE
========================================================

extends
→ USE parent code

implements
→ WRITE all code yourself

========================================================
SHORT MEMORY TRICK
========================================================

extends
→ Reuse code

implements
→ Follow rules
*/
