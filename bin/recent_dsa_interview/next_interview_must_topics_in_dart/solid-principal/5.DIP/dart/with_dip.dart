/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"With DIP, high-level and low-level both depend on abstraction.

NotificationService depends on abstract message service.
EmailService and SmsService implement that abstraction.
I inject needed implementation from outside.

Benefit: I can change delivery method or pass fake service in tests
without rewriting high-level business flow.
This is core of testable Flutter architecture."
==========================================================
*/

/*
With DIP
To adhere to DIP, we introduce an abstraction (INotificationService) that the high-level and low-level modules depend on.
*/

// Abstraction
abstract class INotificationService {
  void send(String message);
}

// Low-level module: EmailService
class EmailService implements INotificationService {
  @override
  void send(String message) {
    print("Sending Email: $message");
  }
}

// Low-level module: SMSService
class SMSService implements INotificationService {
  @override
  void send(String message) {
    print("Sending SMS: $message");
  }
}

// High-level module
class NotificationService {
  final INotificationService notificationService;

  NotificationService(this.notificationService);

  void notify(String message) {
    notificationService.send(message);
  }
}

void main() {
  final emailService = EmailService();
  final smsService = SMSService();

  // High-level module can work with any implementation of INotificationService
  final notificationWithEmail = NotificationService(emailService);
  notificationWithEmail.notify("Hello via Email!");

  final notificationWithSMS = NotificationService(smsService);
  notificationWithSMS.notify("Hello via SMS!");
}
