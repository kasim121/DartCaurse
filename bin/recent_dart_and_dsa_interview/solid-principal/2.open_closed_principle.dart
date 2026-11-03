// ❌ WITHOUT OCP

class WithoutOCP {
  void pay(String paymentType) {
    if (paymentType == "card") {
      print("Card payment");
    } else if (paymentType == "upi") {
      print("UPI payment");
    }
  }
}

// ✅ WITH OCP

abstract class Payment {
  void pay();
}

class CardPayment implements Payment {
  @override
  void pay() {
    print("Card payment");
  }
}

class UpiPayment implements Payment {
  @override
  void pay() {
    print("UPI payment");
  }
}

class CashPayment implements Payment {
  @override
  void pay() {
    print("Cash payment");
  }
}

void main() {
  // ❌ Without OCP
  var withoutOCP = WithoutOCP();

  withoutOCP.pay("card");
  withoutOCP.pay("upi");

  print("");

  // ✅ With OCP
  Payment card = CardPayment();
  Payment upi = UpiPayment();
  Payment cash = CashPayment();

  card.pay();
  upi.pay();
  cash.pay();
}