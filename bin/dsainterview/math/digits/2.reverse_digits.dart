/*
WAP to reverse 72 
input  : 72
output : 27
*/

void main() {
  int number = 12345;

  int num = reverseNum(number);
  print("result : $num");
}

int reverseNum(int number) {
  int reversedNumber = 0;

  while (number > 0) {
    reversedNumber = reversedNumber * 10 + number % 10;
    number ~/= 10;/*The operator ~/= is called the truncating division assignment operator in Dart. It performs integer (or truncating) division and assigns the integer result back to the variable.*/
  }
  return reversedNumber;
}
