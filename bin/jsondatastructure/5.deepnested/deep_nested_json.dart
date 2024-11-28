/*
{
  "store": {
    "name": "Tech Store",
    "location": "New York",
    "owner": {
      "name": "John Doe",
      "contact": {"email": "john.doe@example.com", "phone": "1234567890"}
    }
  }
}

*/
void main() {
  Map<String, dynamic> store = {
    "store": {
      "name": "Tech Store",
      "location": "New York",
      "owner": {
        "name": "John Doe",
        "contact": {"email": "john.doe@example.com", "phone": "1234567890"}
      }
    }
  };

  // Accessing nested object and list
  print('Store Name: ${store['store']['name']}');
  print('Store Location: ${store['store']['location']}');
  print('Owner Name: ${store['store']['owner']['name']}');
  print('Owner Email: ${store['store']['owner']['contact']['email']}');
}
