/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Future is for one-time async result.
It gives one value or one error, then it completes.
I use Future for API calls and storage reads.
I handle it with async and await."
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

Future<String> apiCall() async {
  await Future.delayed(const Duration(milliseconds: 100));
  return 'Kasim';
}

Future<String> getName() async {
  final result = await apiCall(); // wait for one result
  return result;
}

Future<void> fetchData() async {
  print('loading...');
  try {
    final response = await getName();
    print(response); // output: Kasim
  } catch (e) {
    print('error: $e');
  } finally {
    print('done');
  }
}

void main() async {
  // input: call getName()
  final name = await getName();
  print(name); // output: Kasim

  // helpers
  print(await Future.value(10)); // output: 10
  print(await Future.delayed(const Duration(milliseconds: 50), () => 'ok'));
  // output: ok

  await fetchData();
}
