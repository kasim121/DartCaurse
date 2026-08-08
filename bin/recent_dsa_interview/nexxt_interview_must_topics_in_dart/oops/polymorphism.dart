/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Polymorphism means one interface, many implementations.
I call the same method, but behavior can change.
Example: NotificationService can be Email or SMS.
This makes code easy to extend."
==========================================================
*/

// ============================================================
// POLYMORPHISM
// ============================================================

// Definition:
// Polymorphism means one interface or parent class
// can have multiple implementations.
//
// Simple Definition:
// "One Interface, Many Implementations."
//
// Why do we need it?
// It allows us to change the implementation
// without changing the business logic.
// This makes the code flexible, maintainable,
// and easy to extend.

abstract class NotificationService {
  void send();
}

// Email implementation
class EmailService implements NotificationService {
  @override
  void send() {
    print("Email Sent");
  }
}

// SMS implementation
class SmsService implements NotificationService {
  @override
  void send() {
    print("SMS Sent");
  }
}

void main() {

  // Parent Interface Reference
  NotificationService service;

  // Object 1
  service = EmailService();
  service.send(); // Email Sent

  // Object 2
  service = SmsService();
  service.send(); // SMS Sent
}

/*
============================================================
Code Explanation
============================================================

NotificationService
        │
        ▼
Defines a common contract.

        ▲
        │
EmailService      SmsService
        │              │
        ▼              ▼
Both provide their own implementation of send().

NotificationService service;

This reference can point to

✓ EmailService
✓ SmsService
✓ PushNotificationService
✓ WhatsAppService

The variable type never changes.

Only the object changes.

This is called Runtime Polymorphism.

============================================================
Runtime Polymorphism
============================================================

Definition:
The method that gets executed is decided at Runtime.

Achieved in Dart using:
✔ extends
✔ implements
✔ @override

Example:

NotificationService service = EmailService();

service.send();

Output:
Email Sent

Later

service = SmsService();

service.send();

Output:
SMS Sent

The same method (send())
behaves differently depending on
which object is assigned at runtime.

============================================================
Compile-Time Polymorphism
============================================================

Definition:
The method to execute is decided during compile time.

Example (Java)

add(int a, int b)

add(double a, double b)

This is called Method Overloading.

❌ Dart DOES NOT support Method Overloading.

Instead, Dart uses:
✔ Optional Parameters
✔ Named Parameters

Example:

class Calculator {

  int add(int a, [int? b]) {
    return a + (b ?? 0);
  }

}

============================================================
Interview Answer (30 Seconds)
============================================================

Polymorphism means one interface or parent class
can have multiple implementations.

Instead of depending on a concrete class,
we depend on an interface or parent class.

At runtime, the appropriate implementation
is executed based on the object assigned.

In Dart, polymorphism is achieved using
extends or implements together with @override.

Dart supports Runtime Polymorphism,
but it does not support Compile-Time
Polymorphism (Method Overloading).

============================================================
Memory Trick
============================================================

One Interface
        ↓
Many Implementations

NotificationService
        ↓
EmailService
SmsService
PushNotificationService
WhatsAppService

Same Method
Different Behaviour

This is Polymorphism.
*/