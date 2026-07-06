// ============================================================
// ARMSTRONG NUMBER
// ============================================================
//
// Pattern:
// Mathematics (Digit Extraction)
//
// Problem:
// Check whether a number is an Armstrong number.
//
// Example:
//
// 153
//
// Digits = 3
//
// 1³ + 5³ + 3³ = 153
//
// Output:
// true
//
// Time Complexity : O(d)
// Space Complexity: O(1)
//
// ============================================================

void main() {
  List<int> tests = [153, 370, 371, 407, 123, 9474];

  for (int num in tests) {
    print("$num -> ${isArmstrong(num)}");
  }

    List<int> tests1 = [153, 370, 371, 407, 123, 9474];

  print(getArmstrongNumbers(tests1));
}

// ============================================================
// CUSTOM POWER FUNCTION
// ============================================================

int power(int base, int exponent) {
  //base = 3, exponent = 3
  int result = 1;

  for (int i = 0; i < exponent; i++) {
    // i = 0; 0 < 3   true
    // i = 1; 1 < 3;  true
    // i = 2; 2 < 3;  true
    // i = 3; 3 < 3   false;
    result *= base;
    // for 1 = 0; result = ( 1 * 3 = 3 )
    // for i = 1; result = ( 3 * 3 = 9 )
    // for i = 2; result = ( 9 * 3 = 27)
  }

  return result; //27
}

// ============================================================
// OPTIMAL
// Pattern: Mathematics (Digit Extraction)
// ============================================================

bool isArmstrong(int num) {
  //153
  int original = num; // original = 153

  // Number of digits
  int exponent = num.toString().length; // exponent = nums."153" = 3

  int sum = 0;

  while (num > 0) {
    // 153 > 0 true
    // 15  > 0 true
    // 1   > 0 true
    // 0 > 0   false
    int digit = num % 10;
    // digit = 153 % 10 = 3
    // digit = 15  % 10 = 5
    // digit = 1 % 10 = 1
    sum += power(digit, exponent);

    // sum = 0 + [pow(3,3) = result = 27] = sum = 0 + 27 = sum = 27
    // sum = 27 + [pow(5,3) = result = 125] = sum = 27 + 125  = 152
    //sum = 152 + [pow(1,3) = result = 1] = sum = 152 + 1 = sum 153

    num ~/= 10;
    // 153~/10 = 15
    // 15~/10 = 1
    // 1~/10 = 0
  }

  return sum == original; // (sum 153 == original = 153)  => true
}
List<int> getArmstrongNumbers(List<int> nums){
  List<int> result = [];
  for(var num in nums){
    if(isArmstrong(num)){
      result.add(num);
    }
  }
  return result;
}