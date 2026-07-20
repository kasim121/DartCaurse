/*
 * INTERVIEW: this Keyword
 *
 * Q: What does this refer to in Dart?
 * A: The current instance of the class. Used to access instance members
 *    or disambiguate parameters from fields with the same name.
 *
 * Q: What is this.field in a constructor?
 * A: Shorthand for assigning a constructor parameter to an instance field.
 *    this.name means: this.name = name.
 *
 * Q: What is constructor this()?
 * A: Redirecting constructor syntax — calls another constructor in the
 *    same class. Example: Person.guest() : this('Guest', 0);
 *
 * Q: When can you omit this?
 * A: When there is no naming conflict. Use this.field when parameter
 *    name equals field name (common interview pattern).
 */

void main() {
  final alice = Person('Alice', 30);
  print(alice.introduce()); // I'm Alice, age 30

  final guest = Person.guest();
  print(guest.introduce()); // I'm Guest, age 0

  final bob = Person.withDefaultAge('Bob');
  print(bob.introduce()); // age defaults to 18

  // --- this in method chaining (returns this) ---
  final query = QueryBuilder()
      .select('name')
      .from('users')
      .where('active = true')
      .build();
  print('Query: $query');
}

class Person {
  // this.field — assigns parameter to instance field
  Person(this.name, this.age);

  // Redirecting constructor using this()
  Person.guest() : this('Guest', 0);

  // Named constructor delegating to main constructor via this()
  Person.withDefaultAge(String name) : this(name, 18);

  final String name;
  final int age;

  String introduce() {
    // this is optional here but clarifies instance access in interviews
    return "I'm ${this.name}, age $age";
  }
}

class QueryBuilder {
  final _parts = <String>[];

  QueryBuilder select(String cols) {
    _parts.add('SELECT $cols');
    return this; // fluent API — return current instance
  }

  QueryBuilder from(String table) {
    _parts.add('FROM $table');
    return this;
  }

  QueryBuilder where(String condition) {
    _parts.add('WHERE $condition');
    return this;
  }

  String build() => _parts.join(' ');
}
