import 'dart:io';

/*
==========================================================
SPEAKING ANSWER (standard definition + interview depth)
==========================================================

1) STANDARD DEFINITION (say this first)
----------------------------------------------------------
"A Future in Dart represents a single asynchronous value that will be
available at some point in the future. It completes once — either with
a result or with an error."

2) INTERVIEW SPEAKING (explain in depth so they clearly understand)
----------------------------------------------------------
"Let me explain in simple words why we use it and how it works.

In Flutter, many tasks take time — like login API, OTP verify,
reading token from secure storage, or loading profile.
These tasks cannot return answer immediately.

Let me take one real example — Login button.

Suppose user taps Login, and server takes around 3 seconds to reply.

If I do this WITHOUT Future, the app just waits there for those 3 seconds.
In that time, button looks stuck, loader may not animate smoothly,
and user cannot tap anything. The screen feels freeze.
This kind of waiting freeze is called blocking.

Code idea WITHOUT Future:
  String login() {
    sleep(Duration(seconds: 3)); // BLOCKING — UI freezes here
    return 'Login Success';
  }

Now, if I use Future, the problem is solved.
When user taps Login, I start the API as a Future and show a loader.
While API is still going on, UI stays alive, so loader can spin.
When Future completes once, if it is success I go to Home,
if it is error I show a message.
So Future helps me wait for one API result without freezing the UI.

Code idea WITH Future:
  Future<String> login() async {
    await Future.delayed(Duration(seconds: 3)); // NON-BLOCKING wait
    return 'Login Success';
  }
  void onLoginTap() async {
    // show loader
    final result = await login();
    // hide loader / go Home
  }

How Future works:
- First it is pending, meaning work is still going on.
- Then it completes only one time.
- Completion can be success with data, or failure with error.
- After that, Future is finished. It does not keep sending values.

How I write it:
I use async and await.
async marks the function as asynchronous.
await means wait for that Future to finish, then continue next line.
UI does not freeze like normal blocking code, because Dart event loop
manages this async work.

I also handle both cases:
- try → for success data
- catch → for errors like no internet
- finally → to stop loader

Important helpers:
- Future.delayed → run after some time
- Future.wait → wait for many Futures together
- Future.any → complete when first one finishes
- Future.value / Future.error → already completed Future

In UI layer:
- FutureBuilder is standard for simple one-time loading UI
- In my project, I mostly call Future in Provider/controller with async/await,
  then update UI using notifyListeners

One key comparison interviewer expects:
- Future = one result, then done
- Stream = many events over time

So my complete answer is:
standard definition first,
then why we need it,
how it works,
error handling,
real Flutter use,
and Future vs Stream."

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
// SAME LOGIN EXAMPLE — used in main() to understand flow
// ==========================================================

// WITHOUT Future (blocking)
String loginWithoutFuture() {
  print('   API waiting with sleep (UI stuck)...');
  sleep(const Duration(seconds: 20)); // BLOCKING
  return 'Login Success';
}

// WITH Future (solves freeze)
Future<String> loginWithFuture() async {
  print('   API waiting with Future (UI can stay alive)...');
  await Future.delayed(const Duration(seconds: 40)); // NON-BLOCKING
  return 'Login Success';
}

void main() async {
  // ========================================================
  // FLOW 1: WITHOUT Future
  // ========================================================
  print('========== WITHOUT Future ==========');
  print('1) User taps Login');
  print('2) App calls API and waits there only');
  final withoutResult = loginWithoutFuture();
  // during sleep: nothing else can run → freeze feeling
  print('3) API done → $withoutResult');
  print('4) Only now next UI work can run');
  print('Problem: those 2 seconds felt like freeze\n');

  // ========================================================
  // FLOW 2: WITH Future
  // ========================================================
  print('========== WITH Future ==========');
  print('1) User taps Login');
  print('2) Show loader');
  final apiFuture = loginWithFuture(); // start Future
  print('3) UI still alive (loader can spin) while Future pending');
  final withResult = await apiFuture; // complete once
  print('4) Future completed → $withResult');
  print('5) Hide loader / go Home');
  print('Solution: wait for one API result without freeze feeling');
}
