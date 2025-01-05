//containsValue is slower because it must iterate through all values to check for a match.
void main() {
  // Sample directory where the key is the user ID and the value is the user name
  Map<int, String> userDirectory = {
    101: 'Alice',
    102: 'Bob',
    103: 'Charlie',
  };

  // Check if a given user name exists in the directory (value)
  String userNameToCheck = 'Bob';

  if (userDirectory.containsValue(userNameToCheck)) {
    print('User with name "$userNameToCheck" found');
  } else {
    print('User with name "$userNameToCheck" not found');
  }
}
