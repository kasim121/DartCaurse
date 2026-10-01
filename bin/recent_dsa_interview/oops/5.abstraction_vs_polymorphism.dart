// ===============================================================
// MASTER : Abstraction vs Polymorphism
// Run this file. Read the table. Then read the two code blocks.
// ===============================================================
//
// They LOOK same because both can use abstract + @override.
// They are NOT the same idea. Check these 5 lines only:
//
//   Check              Abstraction              Polymorphism
//   ---------------    ---------------------    ----------------------
//   Method body        NO   sendOtp();          YES  send() { ... }
//   How many classes   ONE  implementation      TWO  or more
//   Keyword            implements               extends + @override
//   What you hide      Dio, URL, JSON           nothing (not the goal)
//   What you prove     caller sees WHAT only    same call, many forms
//
// 10 second speak:
//   "Abstraction hides HOW. One contract is enough.
//    Polymorphism is same method, different class behavior.
//    I need two implementations to show polymorphism."
//
// Remember:
//   1 impl  + no body     = abstraction only
//   2 impls + override    = polymorphism
//   both together         = your real Flutter repo (API + mock)
//
// ===============================================================

void main() {
  print("----- ABSTRACTION (hide HOW, one class) -----");
  AuthRepository repo = ApiAuthRepository();
  print(repo.sendOtp("9999999999"));

  print("");
  print("----- POLYMORPHISM (same call, two forms) -----");
  final list = <NotificationService>[
    EmailService(),
    SmsService(),
  ];
  for (final item in list) {
    item.send("OTP is 1234");
  }
}

// ---------- ABSTRACTION : no body, one impl, implements ----------

abstract class AuthRepository {
  String sendOtp(String mobile);
}

class ApiAuthRepository implements AuthRepository {
  @override
  String sendOtp(String mobile) {
    const url = "https://api.mahaehr.gov.in/otp";
    // dio.post(url, data: {"mobile": mobile});
    return "WHAT: sendOtp()   HOW hidden: $url";
  }
}

// ---------- POLYMORPHISM : has body, two children, extends ----------

class NotificationService {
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
