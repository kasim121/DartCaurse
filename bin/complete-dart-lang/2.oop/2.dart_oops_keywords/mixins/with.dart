mixin Logger {
  void log(String message) {
    print("Log: $message");
  }
}

class Service with Logger {
  void performTask() {
    log("Task performed!");
  }
}

void main() {
  Service service = Service();
  service.performTask(); // Output: Log: Task performed!
}
