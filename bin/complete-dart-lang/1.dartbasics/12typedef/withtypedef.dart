/*
2. Detailed answer
“In Dart, typedef allows us to give an alternative name to an existing type, especially a function type. 
It helps simplify complex function signatures and improves code readability and reusability.

We define a typedef using the typedef keyword, followed by the alias name and the type definition.

For example, if multiple functions accept two integers and return an integer, 
we can define a typedef for that function signature and reuse it wherever required.

Real-time use case: In Flutter, we can use typedef to define callback types for button clicks, form events, 
or other user interactions. This makes callback definitions easier to understand and maintain.”
*/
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
