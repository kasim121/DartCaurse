/*
 * INTERVIEW: async / await
 *
 * Q: What does async do?
 * A: Marks a function as asynchronous. It always returns a Future (explicit or auto-wrapped).
 *
 * Q: What does await do?
 * A: Pauses the async function until the Future completes, then unwraps the value (or throws).
 *
 * Q: Can you await non-Future?
 * A: await wraps non-Future values in Future.value automatically.
 *
 * Q: async without await?
 * A: Valid but pointless — function still returns Future. Prefer sync if no async work.
 */

import 'dart:async';

Future<void> main() async {
  print('Fetching user...');

  // await pauses HERE until Future completes
  final user = await fetchUser(1);
  print('User: $user');

  // Sequential awaits — total time = sum of delays
  final profile = await fetchProfile(user['id'] as int);
  print('Profile: $profile');

  // await in loop — sequential (not parallel)
  for (var id in [2, 3]) {
    final u = await fetchUser(id);
    print('Loop user: $u');
  }

  print('Done');
}

Future<Map<String, dynamic>> fetchUser(int id) async {
  await Future.delayed(Duration(milliseconds: 50));
  return {'id': id, 'name': 'User$id'};
}

Future<Map<String, dynamic>> fetchProfile(int userId) async {
  await Future.delayed(Duration(milliseconds: 30));
  return {'userId': userId, 'bio': 'Developer'};
}
