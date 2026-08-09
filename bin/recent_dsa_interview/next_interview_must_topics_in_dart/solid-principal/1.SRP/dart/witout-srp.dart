/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Without SRP, one class does too many jobs.

In this example, one manager creates user, sends email, and logs activity.
These are different reasons to change.
If email template changes, I still edit the same class that also handles user creation.
That increases bug risk and makes testing hard.

So SRP violation means mixed responsibilities in one place.
I explain the pain clearly before I show the good design."
==========================================================
*/

/*

Single Responsibility Principle (SRP)
Definition:
A class should have only one reason to change, meaning it should only have one responsibility.


Example without SRP
Here’s an example where a single class does multiple things, violating SRP:
*/
class UserManager {
  void createUser(String name, String email) {
    print("User $name created with email $email");
  }

  void sendEmail(String email, String message) {
    print("Email sent to $email with message: $message");
  }

  void logActivity(String message) {
    print("LOG: $message");
  }
}

//Imagine you have an application that deals with managing a user's profile. Let's break it down:
//Without SRP:

class UserProfile {
  String name;
  String email;

  UserProfile(this.name, this.email);

  // Single Responsibility Principle Violation
  void saveToDatabase() {
    // Code to save user to database
    print("Saving user $name to the database");
  }

  void sendEmail() {
    // Code to send email to the user
    print("Sending email to $email");
  }
}

void main() {
  UserProfile user = UserProfile("John", "john@example.com");
  user.saveToDatabase(); // Should be separate
  user.sendEmail(); // Should be separate
}
/*

In the above example, the UserProfile class has two responsibilities:

Managing user data (name, email).
Saving the user data to a database.
Sending an email.

This violates the Single Responsibility Principle because if there is a need to change the way we save users to the database or 
send an email, we would have to modify this class. This could lead to tightly coupled code, making it harder to maintain.

*/