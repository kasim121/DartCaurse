// ❌ WITHOUT SRP

class WithoutSRP {
  void saveToDatabase() {
    print("Saving user to database");
  }

  void sendEmailToUser() {
    print("Sending email to user");
  }

  void generateReport() {
    print("Generating report");
  }
}

// ✅ WITH SRP

class UserRepository {
  void saveToDatabase() {
    print("Saving user to database");
  }
}

class EmailService {
  void sendEmailToUser() {
    print("Sending email to user");
  }
}

class ReportService {
  void generateReport() {
    print("Generating report");
  }
}

void main() {
  // ❌ Without SRP
  WithoutSRP()
    ..saveToDatabase()
    ..sendEmailToUser()
    ..generateReport();

  print("");

  // ✅ With SRP
  UserRepository().saveToDatabase();
  EmailService().sendEmailToUser();
  ReportService().generateReport();
}