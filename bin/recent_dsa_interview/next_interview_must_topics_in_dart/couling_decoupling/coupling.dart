Coupling

“Coupling means how strongly one class or module depends on another. When one class directly depends on the internal details or concrete implementation of another class, they are tightly coupled.”

Example:

class EmailService {
  void sendEmail() {
    print("Email sent");
  }
}

class UserController {
  final EmailService emailService = EmailService();

  void registerUser() {
    emailService.sendEmail();
  }
}

Here UserController is directly dependent on EmailService.

UserController
      ↓
EmailService

If we replace EmailService with SmsService, we need to change UserController.

Decoupling

“Decoupling means reducing direct dependency between classes or modules. Instead of depending on a concrete implementation, we depend on an abstraction or contract.”

abstract class NotificationService {
  void send();
}

class EmailService implements NotificationService {
  @override
  void send() {
    print("Email sent");
  }
}

class UserController {
  final NotificationService service;

  UserController(this.service);

  void registerUser() {
    service.send();
  }
}

Now:

UserController
      ↓
NotificationService
      ↑
      |
EmailService

We can later use:

class SmsService implements NotificationService {
  @override
  void send() {
    print("SMS sent");
  }
}

without changing UserController.

Why do we want decoupling?
“Decoupling makes code easier to change, test, maintain, and extend because one component doesn't depend directly on another component's implementation.”

Easy memory

Coupling → depends directly
Decoupling → depends on abstraction

Senior interview answer

“Coupling describes the dependency between components. If one class directly depends on another concrete class, we have tight coupling. Decoupling means reducing that dependency, usually by depending on an abstraction and injecting the implementation. This makes the code easier to test, replace, and maintain.”