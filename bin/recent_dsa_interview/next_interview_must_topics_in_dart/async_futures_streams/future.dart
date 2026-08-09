import 'dart:async';
import 'dart:io';

/*
==========================================================
SPEAKING ANSWER — Future
==========================================================

A) SPEAKING PARAGRAPH (say this to convince interviewer)
----------------------------------------------------------
"A Future represents a single async value that completes once
with a result or an error. We use it for one-time work like login API,
OTP verify, or loading profile. Without Future, if API takes time,
UI can freeze while waiting — button looks stuck and loader may not move.
With Future, I show a loader, UI stays alive, and when Future completes
once, I update UI — go to Home on success or show error on failure.

To work with Future, I use async and await.
async means I mark the function as asynchronous, so it can return a Future.
await means wait here until that Future finishes, then go to the next line.
So first I get the result, then I use it — but UI does not freeze like blocking code,
because Dart event loop manages this async work.

"

Code idea WITHOUT Future:
  String login() {
    sleep(Duration(seconds: 3)); // BLOCKING — UI freeze
    return 'Login Success';
  }

Code idea WITH Future:
  Future<String> login() async {
    await Future.delayed(Duration(seconds: 3)); // NON-BLOCKING
    return 'Login Success';
  }


B) IF THEY ASK MORE (only then say this)
----------------------------------------------------------
"Let me go a bit deeper.

How Future works:
First it is pending, meaning work is still going on.
Then it completes only one time — success with data, or failure with error.
After that Future is finished.

In code I use async and await.
async means this function is asynchronous.
await means wait here until Future finishes, then go to next line.
UI does not freeze like blocking sleep, because Dart event loop
manages this async work.

I also handle both cases properly.
In try I take success data, in catch I handle error like no internet,
and in finally I stop the loader.

There are also some helpers I use.

Future.delayed if I want to wait some time:
  await Future.delayed(Duration(seconds: 2));

Future.wait if I want many APIs together:
  final results = await Future.wait([
    loginApi(),
    profileApi(),
  ]);

Future.any if first completed result is enough:
  final first = await Future.any([
    serverA(),
    serverB(),
  ]);

Future.value or Future.error when result is already ready:
  final ok = Future.value('done');
  final fail = Future.error('failed');

For UI, FutureBuilder is fine for simple one-time loading screen.
But in my project, I mostly call Future inside Provider or controller
with async await, then I update UI using notifyListeners."

==========================================================
*/

/*
==========================================================
FUTURE — Interview notes
==========================================================

1) What is Future?
A Future represents a value that will be available later
(one-time async result).

Future vs Stream:
- Future → one result, then done (API login response)
- Stream → many events over time (internet, notifications)

Simple meaning:
Future = "I will give you one answer later."

2) Why use Future?
Use Future when work takes time and returns once:
- API call (login, leave list, payslip)
- Read token from secure storage
- Load app version / pick a file / one DB read

If continuous events → Stream
If one result → Future

3) How Future works
Start async work → pending → value OR error
Handle with await / then / FutureBuilder

async  → marks function as asynchronous
await  → wait for Future to finish, then continue

4) Future helpers
- Future.value() / Future.error()
- Future.delayed()
- Future.wait([]) / Future.any([])

5) UI
Standard Flutter: FutureBuilder for one-time async UI
Our app: async/await in Providers + notifyListeners()

6) Speaking answer
"Future is for one-time asynchronous results. It gives one
value or one error, then completes. We use Future for API
calls and storage. Stream is for continuous events."

Memory tip:
Future = one result later
Stream = many events over time
==========================================================
*/

// ==========================================================
// ALL IMPORTANT Future SCENARIOS (for interview practice)
// ==========================================================

// Fake APIs
Future<String> loginApi() async {
  await Future.delayed(const Duration(milliseconds: 300));
  return 'Login Success';
}

Future<String> profileApi() async {
  await Future.delayed(const Duration(milliseconds: 500));
  return 'Profile Loaded';
}

Future<String> fastServer() async {
  await Future.delayed(const Duration(milliseconds: 200));
  return 'Server A';
}

Future<String> slowServer() async {
  await Future.delayed(const Duration(milliseconds: 800));
  return 'Server B';
}

Future<String> failingApi() async {
  await Future.delayed(const Duration(milliseconds: 200));
  throw Exception('No internet');
}

// WITHOUT Future (blocking)
String loginWithoutFuture() {
  print('   API waiting with sleep (UI stuck)...');
  sleep(const Duration(seconds: 1)); // BLOCKING
  return 'Login Success';
}

// WITH Future (solves freeze)
Future<String> loginWithFuture() async {
  print('   API waiting with Future (UI can stay alive)...');
  await Future.delayed(const Duration(seconds: 1)); // NON-BLOCKING
  return 'Login Success';
}

void main() async {
  // --------------------------------------------------------
  // 0) PROOF: loader ticks during wait?
  // Timer = fake loader frames (like CircularProgressIndicator paint)
  // --------------------------------------------------------
  print('========== 0) PROOF: loader during wait ==========');
  print('Question: if API takes time, can loader keep moving?\n');

  // ----- WITHOUT Future (blocking sleep) -----
  print('--- WITHOUT Future (sleep) ---');
  print('show loader');
  var blockedTicks = 0;
  final blockedTimer = Timer.periodic(const Duration(milliseconds: 300), (_) {
    blockedTicks++;
    print('loader tick $blockedTicks'); // will NOT print during sleep
  });

  print('API start (blocking sleep 2 sec)...');
  sleep(const Duration(seconds: 2)); // event loop FREEZES here
  print('API done');
  blockedTimer.cancel();
  print('loader ticks during wait = $blockedTicks');
  print('PROOF: 0 ticks (or almost none) → loader did NOT run during wait');
  print('hide loader\n');

  // small gap so output is clear
  await Future.delayed(const Duration(milliseconds: 100));

  // ----- WITH Future (non-blocking) -----
  print('--- WITH Future (Future.delayed) ---');
  print('show loader');
  var liveTicks = 0;
  final liveTimer = Timer.periodic(const Duration(milliseconds: 300), (_) {
    liveTicks++;
    print('loader tick $liveTicks'); // WILL print during Future wait
  });

  print('API start (Future wait 2 sec)...');
  await Future.delayed(const Duration(seconds: 2)); // event loop ALIVE
  print('API done');
  liveTimer.cancel();
  print('loader ticks during wait = $liveTicks');
  print('PROOF: many ticks → loader kept running during wait');
  print('hide loader\n');

  // --------------------------------------------------------
  // 1) WITHOUT Future (blocking) — same idea, short demo
  // --------------------------------------------------------
  print('========== 1) WITHOUT Future ==========');
  print('1) User taps Login');
  final withoutResult = loginWithoutFuture();
  print('2) API done → $withoutResult');
  print('Problem: freeze feeling during wait\n');

  // --------------------------------------------------------
  // 2) WITH Future + async/await (basic success)
  // --------------------------------------------------------
  print('========== 2) WITH Future (async/await) ==========');
  print('1) User taps Login');
  print('2) Show loader');
  final apiFuture = loginWithFuture();
  print('3) UI still alive while Future pending');
  final withResult = await apiFuture;
  print('4) Future completed → $withResult');
  print('5) Hide loader / go Home\n');

  // --------------------------------------------------------
  // 3) Future.delayed
  // --------------------------------------------------------
  print('========== 3) Future.delayed ==========');
  await Future.delayed(const Duration(milliseconds: 300));
  print('waited 300ms, then continued\n');

  // --------------------------------------------------------
  // 4) Future.value (already success)
  // --------------------------------------------------------
  print('========== 4) Future.value ==========');
  final alreadyOk = await Future.value('already done');
  print(alreadyOk); // output: already done
  print('');

  // --------------------------------------------------------
  // 5) Future.error + try/catch
  // --------------------------------------------------------
  print('========== 5) Future.error + try/catch ==========');
  try {
    await Future.error('failed already');
  } catch (e) {
    print('caught error → $e'); // output: failed already
  }
  print('');

  // --------------------------------------------------------
  // 6) try / catch / finally (real API style)
  // --------------------------------------------------------
  print('========== 6) try / catch / finally ==========');
  print('show loader');
  try {
    final data = await loginApi();
    print('success → $data');
  } catch (e) {
    print('error → $e');
  } finally {
    print('hide loader (always runs)\n');
  }

  // failing API example
  print('========== 6b) API failure case ==========');
  print('show loader');
  try {
    await failingApi();
  } catch (e) {
    print('error → $e'); // output: Exception: No internet
  } finally {
    print('hide loader\n');
  }

  // --------------------------------------------------------
  // 7) Future.wait (many APIs together)
  // --------------------------------------------------------
  print('========== 7) Future.wait ==========');
  final all = await Future.wait([loginApi(), profileApi()]);
  print(all); // output: [Login Success, Profile Loaded]
  print('');

  // --------------------------------------------------------
  // 8) Future.any (first one wins)
  // --------------------------------------------------------
  print('========== 8) Future.any ==========');
  final first = await Future.any([fastServer(), slowServer()]);
  print(first); // output: Server A
  print('');

  // --------------------------------------------------------
  // 9) then / catchError / whenComplete
  // --------------------------------------------------------
  print('========== 9) then / catchError / whenComplete ==========');
  await loginApi()
      .then((value) => print('then → $value'))
      .catchError((e) => print('catchError → $e'))
      .whenComplete(() => print('whenComplete → always runs'));
  print('');

  await failingApi()
      .then((value) => print('then → $value'))
      .catchError((e) => print('catchError → $e'))
      .whenComplete(() => print('whenComplete → always runs'));
  print('');

  // --------------------------------------------------------
  // 10) timeout
  // --------------------------------------------------------
  print('========== 10) Future.timeout ==========');
  try {
    await slowServer().timeout(const Duration(milliseconds: 100));
  } catch (e) {
    print('timeout error → $e\n');
  }

  print('===== All important Future scenarios done =====');
}
