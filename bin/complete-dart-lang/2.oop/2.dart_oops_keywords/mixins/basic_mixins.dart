/*
========================================================
MIXIN — STORY + PROBLEM + SOLUTION
========================================================

DEFINITION:

Before mixins, if multiple classes needed the same
functionality, we had to write the same code again
and again inside every class.

This created:
1. Duplicate code
2. Hard maintenance
3. Deep inheritance problems

Dart does NOT support multiple inheritance.

A class can extend only ONE parent class.

Example:
class Dog extends Animal

But what if a class needs:
- Logging ability
- Validation ability
- Tracking ability
all together?

To solve this problem, Dart introduced mixins.

A mixin lets multiple classes share the same
functionality without copying code or using
multiple inheritance.

Mixin is applied using:
with keyword
*/





/*
========================================================
WITHOUT MIXIN
========================================================

Problem:
Every class is writing the same log() method again.
*/

class OrderServiceWithoutMixin {

  void log(String message) {

    print('[LOG]: $message');
  }

  void placeOrder() {

    log('Order placed successfully');
  }
}

class PaymentServiceWithoutMixin {

  void log(String message) {

    print('[LOG]: $message');
  }

  void makePayment() {

    log('Payment completed successfully');
  }
}

class AuthServiceWithoutMixin {

  void log(String message) {

    print('[LOG]: $message');
  }

  void login() {

    log('User logged in successfully');
  }
}

/*
========================================================
MAIN FUNCTION — WITHOUT MIXIN
========================================================

INPUT:
Calling methods from classes
that have duplicate log() methods.
*/

void main() {

  print('========== WITHOUT MIXIN ==========');

  OrderServiceWithoutMixin().placeOrder();

  PaymentServiceWithoutMixin().makePayment();

  AuthServiceWithoutMixin().login();
}

/*
========================================================
OUTPUT — WITHOUT MIXIN
========================================================

========== WITHOUT MIXIN ==========

[LOG]: Order placed successfully
[LOG]: Payment completed successfully
[LOG]: User logged in successfully

========================================================
PROBLEM
========================================================

The same log() method is repeated
inside every class.

Problems:
1. Duplicate code
2. Hard maintenance
3. If logging changes,
   every class must be updated separately
*/





/*
========================================================
MULTIPLE INHERITANCE PROBLEM
========================================================

Dart supports only single inheritance.

This is allowed:
*/

class Animal {}

class Dog extends Animal {}

/*
But this is NOT allowed in Dart:

class SmartPhone extends Camera, MusicPlayer {}

ERROR:
A class can extend only one parent class.

So how can one class use multiple abilities?

Dart solves this using mixins.
*/





/*
========================================================
WITH MIXIN
========================================================

Solution:
Create reusable mixins.
*/

mixin LoggerMixin {

  void log(String message) {

    print('[LOG]: $message');
  }
}

mixin ValidationMixin {

  bool validate(String value) {

    return value.isNotEmpty;
  }
}

/*
========================================================
REUSING MULTIPLE MIXINS
========================================================

Now one class can use multiple abilities
without multiple inheritance.
*/

class OrderService with LoggerMixin, ValidationMixin {

  void placeOrder(String orderId) {

    if (validate(orderId)) {

      log('Order placed successfully');
    }
  }
}

class PaymentService with LoggerMixin {

  void makePayment() {

    log('Payment completed successfully');
  }
}

class AuthService with LoggerMixin {

  void login() {

    log('User logged in successfully');
  }
}

/*
========================================================
MAIN FUNCTION — WITH MIXIN
========================================================

INPUT:
Calling methods from classes
using multiple mixins.
*/

void main2() {

  print('========== WITH MIXIN ==========');

  OrderService().placeOrder('ORD123');

  PaymentService().makePayment();

  AuthService().login();
}

/*
========================================================
OUTPUT — WITH MIXIN
========================================================

========== WITH MIXIN ==========

[LOG]: Order placed successfully
[LOG]: Payment completed successfully
[LOG]: User logged in successfully

========================================================
INTERVIEW STORY EXPLANATION
========================================================

"In real applications, multiple unrelated classes
may need the same functionality like logging,
validation, analytics, or tracking.

Before mixins, we had to write the same code
inside every class repeatedly, which caused
duplicate code and maintenance problems.

Also, Dart does not support multiple inheritance,
so one class cannot extend multiple parent classes.

To solve these problems, Dart introduced mixins.

In this example, OrderService, PaymentService,
and AuthService all need logging functionality.

Instead of rewriting the same log() method
inside every class, I created one LoggerMixin
and reused it using the 'with' keyword.

I also added ValidationMixin to show that
a class can use multiple abilities together
without multiple inheritance."

========================================================
IMPORTANT UNDERSTANDING
========================================================

extends
→ IS-A relationship

Example:
Dog extends Animal

with
→ HAS-ABILITY relationship

Example:
OrderService with LoggerMixin

========================================================
MOST IMPORTANT LINE
========================================================

Mixin helps multiple classes share the same
functionality and also helps solve the limitation
of multiple inheritance in Dart.
*/
