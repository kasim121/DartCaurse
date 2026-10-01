/*
==========================================================
HOW TO RUN
  kotlinc -script 4.polymorphism.kt
==========================================================
Polymorphism: one name, many forms.
Same call send(). Email and SMS each do their own work.
==========================================================
*/

open class NotificationService {
    open fun send(message: String) = println("Generic : $message")
}

class EmailService : NotificationService() {
    override fun send(message: String) = println("Email : $message")
}

class SmsService : NotificationService() {
    override fun send(message: String) = println("SMS : $message")
}

fun main() {
    val list: List<NotificationService> = listOf(EmailService(), SmsService())
    for (item in list) {
    item.send("OTP is 1234")
    }
}

