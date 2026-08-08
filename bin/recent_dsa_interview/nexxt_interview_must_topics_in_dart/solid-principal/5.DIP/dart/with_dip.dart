/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"With DIP, both high-level and low-level depend on abstraction.
NotificationService depends on MessageService interface.
I can inject Email or SMS without changing high-level code.
This is flexible and testable."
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
