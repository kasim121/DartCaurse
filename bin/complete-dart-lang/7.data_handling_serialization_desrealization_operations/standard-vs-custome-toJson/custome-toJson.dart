class User {
  int id;
  String name;
  DateTime createdAt;

  User({required this.id, required this.name, required this.createdAt});

  // Standard toJson method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Custom toJson with specific transformations
  Map<String, dynamic> customToJson() {
    return {
      'userId': id, // Custom key
      'fullName': name.toUpperCase(), // Transform value
      'createdAt': createdAt.millisecondsSinceEpoch, // Use timestamp format
      'isActive': true, // Add a new field
    };
  }
}

void main() {
  User user = User(id: 1, name: "John Doe", createdAt: DateTime.now());
  print("Standard toJson: ${user.toJson()}");
  print("Custom toJson: ${user.customToJson()}");
}
/*
Standard toJson:
{
  "id": 1,
  "name": "John Doe",
  "createdAt": "2024-12-03T12:00:00.000Z"
}

Custom toJson:
{
  "userId": 1,
  "fullName": "JOHN DOE",
  "createdAt": 1701614400000,
  "isActive": true
}

*/