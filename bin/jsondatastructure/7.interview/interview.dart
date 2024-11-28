void main() {
  var products = [
    {"id": 1, "name": "Wireless Mouse"},
    {"id": 2, "name": "Bluetooth Speaker"},
    {"id": 3, "name": "Smartphone"},
    {"id": 4, "name": "Gaming Keyboard"},
    {"id": 5, "name": "Coffee Maker"},
    {"id": 6, "name": "Smartwatch"},
    {"id": 7, "name": "Air Purifier"},
    {"id": 8, "name": "Electric Scooter"},
    {"id": 9, "name": "Yoga Mat"},
    {"id": 10, "name": "LED Desk Lamp"}
  ];
  var selectedItems = [
    {"id": 4},
    {"id": 5},
    {"id": 8},
    {"id": 9}
  ];
  print(products);
  for (int i = 0; i < products.length; i++) {
    for (int j = 0; j < selectedItems.length; j++) {
      if (selectedItems[j]["id"] == products[i]["id"]) {
        print(products[i]);
      }
    }
  }
}
