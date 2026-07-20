import 'dart:convert';

/*
 * INTERVIEW: Serialization vs Deserialization (JSON)
 *
 * Q: What is serialization?
 * A: Converting an in-memory object (Dart class/Map) into a storable/transmittable
 *    format — typically JSON string or Map<String, dynamic>.
 *
 * Q: What is deserialization?
 * A: The reverse — parsing JSON back into Dart objects (Map, class instances).
 *
 * Q: jsonEncode vs jsonDecode?
 * A: jsonEncode(object) → String (Dart → JSON text).
 *    jsonDecode(string) → dynamic, usually Map or List (JSON text → Dart).
 *
 * Q: Why Map<String, dynamic>?
 * A: JSON objects map naturally to Dart Maps. dynamic values cover String,
 *    num, bool, null, List, and nested Map.
 */

class User {
  final int id;
  final String name;

  User({required this.id, required this.name});

  // toJson = serialize instance → Map (hand-written or code-gen with json_serializable)
  Map<String, dynamic> toJson() => {'id': id, 'name': name};

  // fromJson = deserialize Map → instance
  factory User.fromJson(Map<String, dynamic> json) {
    return User(id: json['id'] as int, name: json['name'] as String);
  }
}

void main() {
  final user = User(id: 1, name: 'Alice');

  // Serialize: object → Map → JSON string
  final map = user.toJson();
  final jsonString = jsonEncode(map);
  print('serialized: $jsonString');

  // Deserialize: JSON string → Map → object
  final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
  final restored = User.fromJson(decoded);
  print('deserialized: id=${restored.id}, name=${restored.name}');

  // Nested JSON structure
  final payload = jsonEncode({
    'users': [user.toJson(), User(id: 2, name: 'Bob').toJson()],
    'meta': {'page': 1},
  });
  final parsed = jsonDecode(payload) as Map<String, dynamic>;
  print('nested users count: ${(parsed['users'] as List).length}');
}
