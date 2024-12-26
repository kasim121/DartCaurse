/*
Input: arr[] = {0, -1, 2, -3, 1}, x= -2
Output: Yes
Explanation: If we calculate the sum of the output,1 + (-3) = -2

Input: arr[] = {1, -2, 1, 0, 5}, x = 0
Output: No
*/
void main() {
  List<int> arr = [0, -1, 2, -3, 1];

  int x = -2;
  bool res = pathSum(arr, x);
  print(res);
}

bool pathSum(List<int> arr, int x) {
  for (int i = 0; i < arr.length; i++) {
    for (int j = i + 1; j < arr.length; j++) {
      if (arr[i] + arr[j] == x) {
        return true;
      }
    }
  }
  return false;
}
