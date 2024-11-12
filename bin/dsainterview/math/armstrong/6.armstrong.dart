//Armstrong number is number that is equal to the sum of cubes of its digits.
void main() {
  //int number = 153; // true => 1^3+5^3+3^3 = 1 + 125 + 27 = 153
  int number = 159; // false =>
  print("result ");
  bool res = checkArmstrong(number);
  print("result : $res");
}

bool checkArmstrong(int number) {
  int tempNumber = number;
  int sumOfCubes = 0;

  while (number > 0) {
    int digit = number % 10;
    sumOfCubes = sumOfCubes + (digit * digit * digit);
    number ~/= 10;
  }
  return sumOfCubes == tempNumber;
}
