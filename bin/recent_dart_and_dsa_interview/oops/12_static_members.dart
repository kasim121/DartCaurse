// Static members
// Static fields and methods belong to the class, not individual instances.
// Access them using the class name.
class Session {
  static int activeCount = 0;
  Session() { activeCount++; }
  static bool limitReached(int limit) => activeCount >= limit;
}
void main() {
  Session();
  Session();
  print(Session.activeCount);
  print(Session.limitReached(2));
}
