/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"With SRP, I split responsibilities.

User profile data stays in one class.
Saving to database is another class.
Email sending is another class.
Each class has one clear job and one reason to change.

Benefit: if email logic changes, database class stays safe.
Unit testing also becomes easier because each class is focused.

In Flutter, same idea: UI widget, repository, and service should not all sit in one file forever.
That is how I apply SRP in real project language."
==========================================================
*/

/*

"A class should have only one reason to change."
This means every class should only have one responsibility or task.

*/
class UserProfile {
  String name;
  String email;

  UserProfile(this.name, this.email);
}

class UserDatabase {
  void saveUserToDatabase(UserProfile user) {
    // Code to save user to database
    print("Saving user ${user.name} to the database");
  }
}

class EmailService {
  void sendEmail(UserProfile user) {
    // Code to send email to the user
    print("Sending email to ${user.email}");
  }
}

void main() {
  UserProfile user = UserProfile("John", "john@example.com");

  // Now responsibilities are separated
  UserDatabase userDatabase = UserDatabase();
  EmailService emailService = EmailService();

  userDatabase.saveUserToDatabase(user); // Save user
  emailService.sendEmail(user); // Send email
}
/*
Explanation:
In the second example:

The UserProfile class only holds the user data (name and email). It has one responsibility: representing the user's profile.
The UserDatabase class is responsible for saving users to the database.
The EmailService class is responsible for sending emails to users.
This separation allows for better maintainability. If you need to change the way users are saved to the database or how emails are sent, 
you can do so without affecting other parts of the application.

Why SRP is Important:
Maintenance: 
You can modify or add new features without affecting unrelated parts of the code.
Readability: 
Your code is easier to understand because each class has one responsibility.
Testability: 
You can write tests for each responsibility individually.
How to Master SRP:
Identify Responsibilities: Look at your class and identify its responsibilities. 
If it has more than one, split them into separate classes.

Avoid Large Classes: Large classes with too many methods often indicate that SRP is being violated.
Refactor Gradually: When you encounter a class that violates SRP, refactor it slowly, 
breaking it into smaller classes with one responsibility each.
By mastering SRP, you'll ensure that your code is clean, maintainable, and easy to understand.

*/