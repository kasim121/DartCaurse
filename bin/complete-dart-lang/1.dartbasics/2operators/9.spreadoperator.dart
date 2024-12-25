/*
cascade operator
Use cascade operator when you need to work on a single object and perform multiple operations on it.

spread operator
Use spread operator when you need to combine or expand collections like lists, sets, or maps.

*/

void main() {
  List<int> list1 = [1, 2, 3];
  List<int> list2 = [...list1, 4, 5];
  List<int> list3 = [...list2, 456];
  List<int> list4 = [...list3, 654];
  print(list4); // Outputs: [1, 2, 3, 4, 5, 456, 654]
}
