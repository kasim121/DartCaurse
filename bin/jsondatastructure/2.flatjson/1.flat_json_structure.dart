/*
{
  "id": 1,
  "name": "Wireless Mouse",
  "price": 25.99
}

*/

void main() {
  Map<String, dynamic> map = {
    "id": 1,
    "name": "Wireless Mouse",
    "price": 25.99
  };

  var mapValue1 = map["id"];
  var mapValue2 = map["name"];
  var mapValue3 = map["price"];

  print("Map value: $mapValue1"); //direct key access
  print("Map value: $mapValue2");
  print("Map value: $mapValue3");

  map["new_id"] = map.remove("id");
  map["new_name"] = map.remove("name");
  map["new_price"] = map.remove("price");

  var mapNewValue1 = map["new_id"];
  var mapNewValue2 = map["new_name"];
  var mapNewValue3 = map["new_price"];

  print("after modified keys value: $mapNewValue1"); ////direct key access
  print("after modified keys value: $mapNewValue2");
  print("after modified keys value: $mapNewValue3");
  print("Map value: $mapValue1"); //direct key access
  print("Map value: $mapValue2");
  print("Map value: $mapValue3");

  // Using forEach
  map.forEach((key, value) {
    print('$key: $value');
  });

  // Using keys
  for (var key in map.keys) {
    print('$key: ${map[key]}');
  }

  // Using entries
  for (var entry in map.entries) {
    print('${entry.key}: ${entry.value}');
  }
}
