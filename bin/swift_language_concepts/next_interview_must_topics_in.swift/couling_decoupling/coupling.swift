/*
HOW TO RUN: swift coupling.swift
Coupling = dependency. Decoupling = depend on protocol.
*/
protocol NotificationService { func send() }
class EmailService: NotificationService {
    func send() { print("Email sent") }
}
class SmsService: NotificationService {
    func send() { print("SMS sent") }
}
class UserController {
    let service: NotificationService
    init(service: NotificationService) { self.service = service }
    func notifyUser() { service.send() }
}

func main() {
    UserController(service: EmailService()).notifyUser()
    UserController(service: SmsService()).notifyUser()
}

main()
