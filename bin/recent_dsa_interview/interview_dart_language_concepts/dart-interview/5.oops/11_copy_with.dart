/*
 * INTERVIEW: copyWith Pattern on Immutable Classes
 *
 * Q: What is copyWith?
 * A: A method that creates a NEW instance with some fields changed and
 *    others copied from the current instance. Common with immutable models.
 *
 * Q: Why use copyWith instead of mutating?
 * A: Immutability prevents accidental shared-state bugs, simplifies
 *    equality, works well with const constructors and state management.
 *
 * Q: Typical copyWith signature?
 * A: User copyWith({String? name, int? age}) — nullable params mean
 *    "keep existing if null". Return a new User(...).
 *
 * Q: copyWith vs cascade (..)?
 * A: Cascade mutates in place. copyWith returns a new immutable object.
 *    Prefer copyWith for value objects / state classes.
 */

void main() {
  const original = User(id: 1, name: 'Alice', age: 28, isActive: true);
  print('Original: $original');

  // Change one field — rest copied from original
  final renamed = original.copyWith(name: 'Alicia');
  print('Renamed: $renamed');

  // Change multiple fields
  final promoted = original.copyWith(name: 'Alicia', age: 29);
  print('Promoted: $promoted');

  // Explicit null with copyWithNullable pattern (when null is valid value)
  final cleared = UserProfile(displayName: 'Bob', bio: 'Developer');
  final noBio = cleared.copyWithNullable(bio: null);
  print('Bio cleared: $noBio');

  // Equality — immutable + const-friendly
  print('Same id/name? ${original == renamed.copyWith(name: 'Alice')}');
}

class User {
  const User({
    required this.id,
    required this.name,
    required this.age,
    this.isActive = false,
  });

  final int id;
  final String name;
  final int age;
  final bool isActive;

  User copyWith({
    int? id,
    String? name,
    int? age,
    bool? isActive,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() => 'User(id: $id, name: $name, age: $age, active: $isActive)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          id == other.id &&
          name == other.name &&
          age == other.age &&
          isActive == other.isActive;

  @override
  int get hashCode => Object.hash(id, name, age, isActive);
}

// When null IS a meaningful value, use a wrapper or sentinel
class UserProfile {
  UserProfile({this.displayName, this.bio});

  final String? displayName;
  final String? bio;

  UserProfile copyWithNullable({Object? displayName, Object? bio}) {
    return UserProfile(
      displayName:
          displayName == _unset ? this.displayName : displayName as String?,
      bio: bio == _unset ? this.bio : bio as String?,
    );
  }

  static const _unset = Object();

  @override
  String toString() => 'UserProfile(name: $displayName, bio: $bio)';
}
