/*
typedef helps in maintaining clear and concise code, especially in projects with complex function signatures.
*/

void handleEvent(void Function(String, int) callback) {
  callback("Event Triggered", 42);
}

void main() {
  handleEvent((String message, int code) {
    print("Message: $message, Code: $code");
  });
}
