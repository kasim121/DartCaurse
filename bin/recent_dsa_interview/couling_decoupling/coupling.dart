/*
==================================================
COUPLING AND DECOUPLING
==================================================
**Coupling** means how much one class or module **depends on another class or module**.

When one class directly depends on the concrete implementation of another class, they are **tightly coupled**.

For example:

```text
UserController
      ↓
EmailService
```

If `UserController` directly creates `EmailService`, it is tightly coupled. If we replace `EmailService` with `SmsService`, 
we need to change `UserController`.

**Decoupling** means reducing the direct dependency between classes.

We can use an **interface or abstraction** between them:

```text
UserController
      ↓
NotificationService
      ↑
EmailService / SmsService
```

Now `UserController` depends on the `NotificationService` abstraction instead of a specific implementation.

So, if we replace `EmailService` with `SmsService`, we don't need to change the `UserController`.

The main difference is that **coupling means dependency between classes, while decoupling means reducing that 
dependency by using abstractions**.



==================================================
*/

class EmailService {
  void sendEmail() {
    print("Email sent");
  }
}

class UserControllerCoupled {
  final EmailService emailService = EmailService();

  void registerUser() {
    emailService.sendEmail();
  }
}

/*
==================================================
DECOUPLING
==================================================

Definition:

Decoupling means reducing direct dependency
between classes or modules.

Instead of depending on a concrete implementation,
we depend on an abstraction or contract.

UserController
      ↓
NotificationService
      ↑
      |
EmailService

UserController does not care whether the
implementation is EmailService or SmsService.

==================================================
*/

// Abstraction / Contract
abstract class NotificationService {
  void send();
}

// Concrete implementation
class EmailNotificationService implements NotificationService {
  @override
  void send() {
    print("Email sent");
  }
}

// Another implementation
class SmsService implements NotificationService {
  @override
  void send() {
    print("SMS sent");
  }
}

// Depends on abstraction, not concrete implementation
class UserController {
  final NotificationService service;

  UserController(this.service);

  void registerUser() {
    service.send();
  }
}

/*
==================================================
MAIN
==================================================
*/

void main() {
  // -------------------------------
  // TIGHTLY COUPLED
  // -------------------------------

  UserControllerCoupled coupledController =
      UserControllerCoupled();

  coupledController.registerUser();

  // -------------------------------
  // DECOUPLED - EMAIL
  // -------------------------------

  UserController emailController =
      UserController(EmailNotificationService());

  emailController.registerUser();

  // -------------------------------
  // DECOUPLED - SMS
  // -------------------------------

  UserController smsController =
      UserController(SmsService());

  smsController.registerUser();
}

/*
==================================================
OUTPUT
==================================================

Email sent
Email sent
SMS sent

==================================================
WHY DO WE WANT DECOUPLING?
==================================================

Decoupling makes code easier to:

✓ Change
✓ Test
✓ Maintain
✓ Extend
✓ Replace implementations

Because one component does not directly depend
on another component's implementation.

==================================================
EASY MEMORY
==================================================

Coupling
→ Depends directly on concrete class

Decoupling
→ Depends on abstraction

==================================================
SENIOR INTERVIEW ANSWER
==================================================

"Coupling describes the dependency between
components. If one class directly depends on
another concrete class, we have tight coupling.

Decoupling means reducing that dependency,
usually by depending on an abstraction and
injecting the implementation.

This makes the code easier to test, replace,
extend, and maintain."

==================================================
*/ 
