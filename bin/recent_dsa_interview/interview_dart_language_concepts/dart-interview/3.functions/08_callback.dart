/*
 * INTERVIEW: Callbacks
 *
 * Q: What is a callback?
 * A: A function passed as an argument to another function, invoked later
 *    when an event occurs or work completes ("call me back").
 *
 * Q: Why use callbacks?
 * A: Decouple caller from implementation — async completion, event handling,
 *    customizable behavior (sort comparator, button onPressed).
 *
 * Q: Callback vs async/await?
 * A: Callbacks nest (callback hell). async/await flattens async flow.
 *    Under the hood, Futures still use callbacks.
 *
 * Q: Typing callbacks?
 * A: Prefer void Function(String) or typedef aliases over raw Function.
 */

typedef OnComplete = void Function(String result);
typedef OnError = void Function(Object error);

void fetchData(String url, {required OnComplete onSuccess, OnError? onError}) {
  // Simulate async work
  if (url.isEmpty) {
    onError?.call('Empty URL');
    return;
  }
  onSuccess('Data from $url');
}

void forEachItem(List<int> items, void Function(int item) callback) {
  for (final item in items) {
    callback(item);
  }
}

void main() {
  // Named callback params — common in Flutter (onPressed, builder)
  fetchData(
    'api/users',
    onSuccess: (result) => print('Success: $result'),
    onError: (e) => print('Error: $e'),
  );

  fetchData('', onSuccess: (r) => print(r), onError: (e) => print('Error: $e'));

  // Inline callback
  forEachItem([10, 20, 30], (item) {
    print('Processing $item');
  });

  // Callback returning value via another pattern (sync)
  final doubled = transform([1, 2, 3], (x) => x * 2);
  print(doubled); // [2, 4, 6]
}

List<R> transform<T, R>(List<T> items, R Function(T) mapper) {
  return items.map(mapper).toList();
}
