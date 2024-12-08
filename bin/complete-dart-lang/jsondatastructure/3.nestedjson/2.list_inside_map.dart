/*
{
  "products": [
    {"id": 1, "name": "Wireless Mouse", "price": 25.99},
    {"id": 2, "name": "Bluetooth Speaker", "price": 45.99}
  ],
  "store": {"name": "Tech Store", "location": "New York"}
}


*/
void main() {
  Map<String, dynamic> store = {
    "products": [
      {"id": 1, "name": "Wireless Mouse", "price": 25.99},
      {"id": 2, "name": "Bluetooth Speaker", "price": 45.99}
    ],
    "store": {"name": "Tech Store", "location": "New York"}
  };

  // Accessing nested list
  store['products'].forEach((product) {
    product.forEach((key, value) {
      print('$key: $value');
    });
  });

  // Accessing store info
  print('Store Name: ${store['store']['name']}');
  print('Store Location: ${store['store']['location']}');
}
