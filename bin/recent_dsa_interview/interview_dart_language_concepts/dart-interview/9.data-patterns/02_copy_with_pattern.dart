/*
 * INTERVIEW: copyWith Pattern (Immutable Updates)
 *
 * Q: What problem does copyWith solve?
 * A: Immutable objects cannot be mutated. copyWith creates a NEW instance
 *    with selective field overrides — safe for state management (Bloc, Riverpod).
 *
 * Q: Why not just mutate fields?
 * A: Mutation breaks referential equality checks, makes change detection hard,
 *    and causes subtle bugs in reactive UI frameworks.
 *
 * Q: Nullable fields in copyWith?
 * A: Use a sentinel or Object? wrapper to distinguish "keep old" vs "set null".
 *    Flutter's common pattern: optional params default to keeping existing value.
 *
 * Q: Interview tip?
 * A: Mention freezed / built_value packages that generate copyWith automatically.
 */

class Profile {
  final String name;
  final int age;
  final String? bio;

  const Profile({required this.name, required this.age, this.bio});

  Profile copyWith({
    String? name,
    int? age,
    Object? bio = _sentinel, // allows explicit null vs omit
  }) {
    return Profile(
      name: name ?? this.name,
      age: age ?? this.age,
      bio: bio == _sentinel ? this.bio : bio as String?,
    );
  }

  @override
  String toString() => 'Profile(name: $name, age: $age, bio: $bio)';
}

const _sentinel = Object();

void main() {
  const original = Profile(name: 'Alice', age: 30, bio: 'Engineer');

  // Change one field — others preserved
  final older = original.copyWith(age: 31);
  print('older: $older');

  // Clear optional field explicitly
  final noBio = original.copyWith(bio: null);
  print('noBio: $noBio');

  // Original unchanged — immutability guarantee
  print('original still: $original');
}
