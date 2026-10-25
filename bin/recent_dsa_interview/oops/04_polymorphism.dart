// Polymorphism
// A common type can represent different implementations. Calling an
// overridden method invokes the implementation for the actual object.
abstract class NotificationService {
  void send(String message);
}
class EmailNotification extends NotificationService {
  @override
  void send(String message) => print('Email: $message');
}
class SmsNotification extends NotificationService {
  @override
  void send(String message) => print('SMS: $message');
}
void notify(NotificationService service) => service.send('Leave approved');
void main() {
  notify(EmailNotification());
  notify(SmsNotification());
}
