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
      'createdAt': createdAt.toIso8601String(), // Standard ISO string
    };
  }
}

void main() {
  User user = User(id: 1, name: "John Doe", createdAt: DateTime.now());
  print("Standard toJson: ${user.toJson()}");
}
/*
{
  "id": 1,
  "name": "John Doe",
  "createdAt": "2024-12-03T12:00:00.000Z"
}
*/