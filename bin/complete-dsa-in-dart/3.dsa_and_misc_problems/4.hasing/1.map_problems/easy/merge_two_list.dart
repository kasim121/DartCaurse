void main() {
  // List<int> list1 = [10, 20, 30, 40, 50];
  // List<String> lis2 = ['a', 'b', 'c', 'd', 'e', 'f'];

  List<int> list1 = [10, 20, 30, 40, 50];
  List<String> lis2 = [
    'a',
    'b',
    'c',
    'd',
    'e',
  ];

  Map<String, int> mapMergedData = mergeListWithMap(list1, lis2);
  print(mapMergedData);
}

Map<String, int> mergeListWithMap(List<int> list1, List<String> list2) {
  Map<String, int> mapResult = {};
  int minLength = list1.length < list2.length ? list1.length : list2.length;
  for (int i = 0; i < minLength; i++) {
    mapResult[list2[i]] = list1[i];
  }
  return mapResult;
}
