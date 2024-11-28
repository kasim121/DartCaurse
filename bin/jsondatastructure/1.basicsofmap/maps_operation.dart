void main() {
  // 1. Create a Map
  Map<String, dynamic> map = {
    "id": 1,
    "name": "Wireless Mouse",
    "price": 25.99,
  };

  print("Initial Map: $map");

  // 2. Access a Value
  var name = map["name"];
  print("Accessed Value (name): $name");

  // 3. Add or Update a Key-Value Pair
  map["stock"] = 50; // Add a new key
  map["price"] = 30.99; // Update an existing key
  print("Map after adding/updating: $map");

  // 4. Remove a Key-Value Pair
  var removedValue = map.remove("price"); // Remove "price"
  print("Removed Value (price): $removedValue");
  print("Map after removal: $map");

  // 5. Check for a Key or Value
  bool hasKey = map.containsKey("name");
  bool hasValue = map.containsValue(1);
  print("Contains key 'name': $hasKey");
  print("Contains value 1: $hasValue");

  // 6. Iterate Through a Map
  print("Iterating through map:");
  map.forEach((key, value) {
    print("$key: $value");
  });

  // 7. Clear the Map
  map.clear();
  print("Map after clearing: $map");

  // 8. Create a new Map and Merge
  Map<String, dynamic> map1 = {"id": 1, "category": "Electronics"};
  Map<String, dynamic> map2 = {"name": "Laptop", "price": 800.00};
  map1.addAll(map2); // Merge map2 into map1
  print("Merged Map: $map1");

  // 9. Get Keys and Values
  print("Keys: ${map1.keys}");
  print("Values: ${map1.values}");

  // 10. Transform Keys and Values
  var newMap = map1.map((key, value) {
    return MapEntry(key.toUpperCase(), value);
  });
  print("Transformed Map: $newMap");
}
