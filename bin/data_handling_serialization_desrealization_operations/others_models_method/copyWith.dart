/*
copyWith Method
The copyWith method is often used in Dart models to allow creating a copy of an object with modified values. 
While it is not directly related to JSON serialization, 
it can be useful when you want to create a new object based on an existing one and then use fromJson or toJson for serialization.
*/
class User {
  final int id;
  final String name;
  final int age;

  User({required this.id, required this.name, required this.age});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      age: json['age'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
    };
  }

  // The copyWith method allows modifying only selected fields.
  User copyWith({int? id, String? name, int? age}) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
    );
  }
}

void main() {
  // Example User object
  User user = User(id: 1, name: "John Doe", age: 30);

  // Using copyWith to modify the user
  User modifiedUser = user.copyWith(name: "Jane Doe");

  // Printing the modified user
  print('User: ${modifiedUser.name}, Age: ${modifiedUser.age}');
}
