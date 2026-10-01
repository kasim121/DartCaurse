/*
==========================================================
HOW TO RUN
  swift 4.polymorphism.swift
==========================================================
Polymorphism: same send() call, Email and SMS differ.
==========================================================
*/

class NotificationService {
    func send(_ message: String) { print("Generic : \(message)") }
}

class EmailService: NotificationService {
    override func send(_ message: String) { print("Email : \(message)") }
}

class SmsService: NotificationService {
    override func send(_ message: String) { print("SMS : \(message)") }
}

func main() {
    let list: [NotificationService] = [EmailService(), SmsService()]
    for item in list {
        item.send("OTP is 1234")
    }
}

main()
