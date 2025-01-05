void main() {
  // Original map with names and ages
  Map<String, int> ages = {'Alice': 25, 'Bob': 30, 'Charlie': 35};

  // Print the original map
  print('Original Map: $ages');

  // Filter the map to include only entries where the age is <= 30
  Map<String, int> filterMap =
      Map.fromEntries(ages.entries.where((element) => element.value <= 30));

  // Convert the filtered map to a list of values (ages)
  List<int> filteredAges = filterMap.values.toList();

  // Print the filtered list of values (ages)
  print('Filtered List of Ages: $filteredAges');
}
