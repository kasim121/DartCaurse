// ===============================================================
// 🔹 4. POLYMORPHISM
// ===============================================================
//
// Definition:
//   One name, many forms.
//   The same method behaves differently in different classes.
//
// Easy meaning:
//   Same call: item.send()
//   Email sends email. SMS sends SMS.
//
// Look at the code (this is the difference):
//   send() HAS a body in the parent.
//   TWO children OVERRIDE it. extends.
//   Same line in a loop. Two different prints.
//
// Interview:
//   "I call send() once. Email and SMS each do their own work."
//
// ===============================================================

void main() {
  final list = <NotificationService>[
    EmailService(),
    SmsService(),
  ];

  // SAME call. TWO forms. This line is polymorphism.
  for (final item in list) {
    item.send("OTP is 1234");
  }
}

class NotificationService {
  // HAS a body = default form. Not a hidden API.
  void send(String message) {
    print("Generic : $message");
  }
}

class EmailService extends NotificationService {
  @override
  void send(String message) {
    print("Email : $message");
  }
}

class SmsService extends NotificationService {
  @override
  void send(String message) {
    print("SMS : $message");
  }
}
