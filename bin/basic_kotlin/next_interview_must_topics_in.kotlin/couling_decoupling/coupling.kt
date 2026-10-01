/*
==========================================================
HOW TO RUN
  kotlinc -script coupling.kt
==========================================================
Coupling = how much one class depends on another.
Decoupling = depend on abstraction, not EmailService directly.
==========================================================
*/

interface NotificationService {
    fun send()
}

class EmailService : NotificationService {
    override fun send() = println("Email sent")
}

class SmsService : NotificationService {
    override fun send() = println("SMS sent")
}

class UserController(private val service: NotificationService) {
    fun notifyUser() = service.send()
}

fun main() {
    UserController(EmailService()).notifyUser()
    UserController(SmsService()).notifyUser()
}

