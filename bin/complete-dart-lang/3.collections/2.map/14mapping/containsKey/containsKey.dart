//containsKey is generally faster because maps are optimized for key lookups.

void main() {
  // Sample directory where the key is the user ID and the value is the user name
  Map<int, String> userDirectory = {
    101: 'Alice',
    102: 'Bob',
    103: 'Charlie',
  };

  // Check if a given user ID exists in the directory (key)
  int userIdToCheck = 102;

  if (userDirectory.containsKey(userIdToCheck)) {
    print('User with ID $userIdToCheck found: ${userDirectory[userIdToCheck]}');
  } else {
    print('User with ID $userIdToCheck not found');
  }
}
