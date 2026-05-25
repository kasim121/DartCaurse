/*
========================================================
ABSTRACT CLASS — EASY INTERVIEW VERSION
========================================================

DEFINITION:

An abstract class is an incomplete class.

It is used to define common rules or structure
that child classes must follow.

We cannot create objects of an abstract class.

Abstract classes are mainly used with:
1. extends
2. implements

========================================================
CASE 1:
ABSTRACT WITH EXTENDS
========================================================

extends:
- Reuses code
- Child gets parent functionality
- Child can also override methods
*/

abstract class Animal {

  // Normal method with body
  void eat() {

    print('Animal is eating');
  }

  // Abstract method
  void sound();
}

/*
Dog extends Animal.

Dog gets:
1. eat() method automatically
2. Must implement sound()
*/

class Dog extends Animal {

  @override
  void sound() {

    print('Dog barks');
  }
}

/*
========================================================
MAIN FUNCTION — EXTENDS
========================================================
*/

void main() {

  Dog dog = Dog();

  // Reused from parent
  dog.eat();

  // Implemented in child
  dog.sound();

  print('----------------');
}

/*
========================================================
OUTPUT — EXTENDS
========================================================

Animal is eating
Dog barks

========================================================
IMPORTANT UNDERSTANDING
========================================================

extends:
- Reuses parent code
- Child gets existing functionality
- Child-parent relationship

Dog extends Animal
→ Dog IS AN Animal
*/






/*
========================================================
CASE 2:
ABSTRACT WITH IMPLEMENTS
========================================================

implements:
- Does NOT reuse code
- Forces child to write all methods again
- Works like a contract
*/

abstract class Payment {

  void pay();

  void refund();
}

/*
UPIPayment implements Payment.

UPIPayment MUST write:
1. pay()
2. refund()

Even though Payment already has methods.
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
MAIN FUNCTION — IMPLEMENTS
========================================================
*/

void main2() {

  UPIPayment upi = UPIPayment();

  upi.pay();

  upi.refund();
}

/*
========================================================
OUTPUT — IMPLEMENTS
========================================================

UPI Payment Success
UPI Refund Success

========================================================
IMPORTANT UNDERSTANDING
========================================================

implements:
- No code reuse
- Forces structure/rules
- Child must write everything again

UPIPayment implements Payment
→ UPIPayment follows Payment contract

========================================================
MOST IMPORTANT INTERVIEW DIFFERENCE
========================================================

ABSTRACT + extends
→ Reuse code + force some methods

ABSTRACT + implements
→ Only force rules, no code reuse

========================================================
SHORT MEMORY TRICK
========================================================

extends
→ USE parent code

implements
→ WRITE all code yourself
*/
