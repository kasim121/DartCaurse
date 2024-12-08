/*
[
  {"id": 1, "name": "Wireless Mouse", "price": 25.99},
  {"id": 2, "name": "Bluetooth Speaker", "price": 45.99}
]

*/
void main() {
  List<Map<String, dynamic>> products = [
    {"id": 1, "name": "Wireless Mouse", "price": 25.99},
    {"id": 2, "name": "Bluetooth Speaker", "price": 45.99}
  ];

  // Iterate using forEach
  for (var product in products) {
    product.forEach((key, value) {
      print('$key: $value');
    });
  }
}
//output
/*
id: 1
name: Wireless Mouse
price: 25.99
id: 2
name: Bluetooth Speaker
price: 45.99
*/