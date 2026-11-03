// Factory constructors
// A factory constructor may return a cached object, a subtype, or an instance
// selected by input. It does not have to create a new object every call.
class User {
  final String role;
  User._(this.role);
  factory User(String role) =>
      role == 'admin' ? AdminUser() : User._(role);
}
class AdminUser extends User {
  AdminUser() : super._('admin');
}
void main() {
  final User user = User('admin');
  print('${user.role}; is admin type: ${user is AdminUser}');
}
