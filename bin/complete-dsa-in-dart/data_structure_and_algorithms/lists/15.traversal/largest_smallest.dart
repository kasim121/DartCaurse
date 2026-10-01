/*
//60/1
Maximum and minimum of an array using minimum number of comparisons
Last Updated : 25 Oct, 2025
Given an array of integers arr[], the task is to find the maximum and minimum elements in the array using the minimum number of comparisons.

Examples:

Input: arr[] = [3, 5, 4, 1, 9]
Output: [1, 9]
Explanation: The minimum element is 1, and the maximum element is 9.

Input: arr[] = [22, 14, 8, 17, 35, 3]
Output: [3, 35] 
Explanation: The minimum element is 3, and the maximum element is 35.
*/
void main(){
  var arr = [3, 5, 4, 1, 9];
  print(largestSmallest(arr));

}
List<int> largestSmallest(List<int> arr){
  if(arr.isEmpty) return [0,0];
  int smallest = arr[0];
  int largest = arr[0];

  for(var num in arr){
    if(num < smallest){
      smallest = num;
    }if(num>largest){
      largest = num;
    }

    List<int> res= [];
    res.add(smallest);
    res.add(largest);
  }
  return [smallest,largest];
}