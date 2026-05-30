void main() {
  // 1. String
  String name = "Flutter";
  print("String: $name");

  // 2. Integer
  int age = 25;
  print("Integer: $age");

  // 3. Double
  double rating = 4.5;
  print("Double: $rating");

  // 4. Boolean
  bool isActive = true;
  print("Boolean: $isActive");

  // 5. Null
  String? city;
  print("Null: $city");

  // 6. Object
  Map<String, dynamic> user = {
    "id": 1,
    "name": "Kasim",
  };
  print("Object: $user");

  // 7. Empty List
  List<dynamic> emptyList = [];
  print("Empty List: $emptyList");

  // 8. List<String>
  List<String> technologies = [
    "Flutter",
    "Dart",
    "Firebase",
  ];
  print("List<String>: $technologies");

  // 9. List<int>
  List<int> numbers = [1, 2, 3];
  print("List<int>: $numbers");

  // 10. List<double>
  List<double> ratings = [4.5, 3.2, 4.8];
  print("List<double>: $ratings");

  // 11. List<bool>
  List<bool> flags = [true, false, true];
  print("List<bool>: $flags");

  // 12. List<Map>
  List<Map<String, dynamic>> users = [
    {"id": 1, "name": "Kasim"},
    {"id": 2, "name": "Ali"},
  ];
  print("List<Map>: $users");

  // 13. Nested Object
  Map<String, dynamic> nestedObject = {
    "id": 1,
    "address": {
      "city": "Mumbai",
      "pincode": "400001",
    }
  };
  print("Nested Object: $nestedObject");

  // 14. Object With Array
  Map<String, dynamic> restaurant = {
    "name": "Restaurant",
    "cuisines": ["Indian", "Chinese"],
  };
  print("Object With Array: $restaurant");

  // 15. Object With Array Of Objects
  Map<String, dynamic> response = {
    "users": [
      {"id": 1, "name": "Kasim"},
      {"id": 2, "name": "Ali"},
    ]
  };
  print("Object With Array Of Objects: $response");

  // 16. Pagination Response
  Map<String, dynamic> paginatedResponse = {
    "data": [],
    "pagination": {
      "page": 1,
      "pageSize": 10,
      "hasNextPage": true,
    }
  };
  print("Pagination Response: $paginatedResponse");

  // 17. Deeply Nested JSON
  Map<String, dynamic> deepJson = {
    "restaurant": {
      "menu": {
        "categories": [
          {
            "items": [
              {"name": "Paneer Tikka"}
            ]
          }
        ]
      }
    }
  };
  print("Deeply Nested JSON: $deepJson");

  // 18. Mixed API Response
  Map<String, dynamic> mixedResponse = {
    "status": "success",
    "message": "Data fetched successfully",
    "data": [],
    "pagination": {},
    "errors": null,
  };
  print("Mixed Response: $mixedResponse");
}