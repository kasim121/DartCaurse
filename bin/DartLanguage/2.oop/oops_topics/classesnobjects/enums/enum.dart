/*
An enum is a special type that represents a fixed number of constant values.
An enum is declared using the keyword enum followed by the enum’s name

*/
enum Color {
  red,
  green,
  blue,
  yellow,
}

void main() {
  Color favoriteColor = Color.blue;

  switch (favoriteColor) {
    case Color.red:
      print('Your favorite color is red.');
      break;
    case Color.green:
      print('Your favorite color is green.');
      break;
    case Color.blue:
      print('Your favorite color is blue.');
      break;
    case Color.yellow:
      print('Your favorite color is yellow.');
      break;
    default:
      print('You have no favorite color.');
  }
}
