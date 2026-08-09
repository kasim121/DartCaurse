/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Without DIP, high-level module depends directly on low-level concrete class.

Example: NotificationService directly depends on EmailService.
If I want SMS or fake service for test, I must modify high-level class.
That is tight coupling from top to bottom.

DIP says this direction is wrong for flexible architecture."
==========================================================
*/

/*
Dependency Inversion Principle (DIP) Overview
The Dependency Inversion Principle (DIP) states that high-level modules should not depend on low-level modules. Both should depend on abstractions. Abstractions should not depend on details; details should depend on abstractions.

This principle ensures loose coupling between classes by introducing interfaces or abstract classes.

Without DIP
In this example, a NotificationService class depends directly on a low-level implementation (EmailService).
*/

// Low-level module
class EmailService {
  void sendEmail(String message) {
    print("Sending Email: $message");
  }
}

// High-level module
class NotificationService {
  final EmailService emailService;

  NotificationService(this.emailService);

  void notify(String message) {
    emailService.sendEmail(message);
  }
}

void main() {
  final emailService = EmailService();
  final notificationService = NotificationService(emailService);

  notificationService.notify("Hello, DIP!");
}

/*
Why this violates DIP:
The NotificationService is tightly coupled with the EmailService implementation.
If the notification mechanism changes (e.g., SMS or push notifications), the NotificationService must also change.
This tight coupling makes the system rigid and harder to extend or test.

*/