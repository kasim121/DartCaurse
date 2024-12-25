// Define a typedef for the callback function
typedef EventCallback = void Function(String message, int code);

void handleEvent(EventCallback callback) {
  callback("Event Triggered", 42);
}

void main() {
  handleEvent((message, code) {
    print("Message: $message, Code: $code");
  });
}
