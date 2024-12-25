typedef GreetFunction = void Function(String name);

void greet(String name) {
  print('Hello, $name!');
}

void main() {
  // Now using the typedef to define the type of greet
  GreetFunction greetUser = greet;
  greetUser('Alice');
}
