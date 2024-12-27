/*
{
  "product": "Wireless Mouse",
  "available": true,
  "categories": ["Electronics", "Accessories"]
}

*/
void main() {
  Map<String, dynamic> product = {
    "product": "Wireless Mouse",
    "available": true,
    "categories": ["Electronics", "Accessories"]
  };

  // Direct key access
  print('Product: ${product['product']}');
  print('Available: ${product['available']}');
  print('Categories: ${product['categories']}');

  // Using forEach
  product.forEach((key, value) {
    print('$key: $value');
  });
}
