/*
[
  {"id": 1, "name": "Wireless Mouse", "price": 25.99},
  {"id": 2, "name": "Bluetooth Speaker", "price": 45.99},
  {"id": 3, "name": "Smartphone", "price": 599.99}
]

*/
void main() {
  List<Map<String, dynamic>> products = [
    {"id": 1, "name": "Wireless Mouse", "price": 25.99},
    {"id": 2, "name": "Bluetooth Speaker", "price": 45.99},
    {"id": 3, "name": "Smartphone", "price": 599.99}
  ];

  // Using forEach to access each product
  for (var product in products) {
    print(
        'ID: ${product['id']}, Name: ${product['name']}, Price: ${product['price']}');
  }
}
