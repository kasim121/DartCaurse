[20/07, 14:36] .: In Dart, we use final and const when we don’t want a value to change.

final is used for values that come while the app is running. Once we assign it, we cannot change it again. So if someone tries to update that value later by mistake, Dart will not allow it. This keeps the data safe and helps avoid bugs in the app.

const is used for values that are already known before the app starts. Like app name, colors, or route names. Dart creates them once and reuses them, so it also saves memory.

So the simple difference is — final is for runtime values, and const is for compile-time values.
[20/07, 14:37] .: void main() {
  // In Dart, we use final and const when we don’t want a value to change.
  //
  // final is used for values that come while the app is running.
  // Once we assign it, we cannot change it again.
  // So if someone tries to update that value later by mistake,
  // Dart will not allow it. This keeps the data safe and helps avoid bugs in the app.
  //
  // const is used for values that are already known before the app starts.
  // Like app name, colors, or route names.
  // Dart creates them once and reuses them, so it also saves memory.
  //
  // So the simple difference is —
  // final is for runtime values, and const is for compile-time values.

  // final example (runtime)
  final employeeId = "EMP123";
  final currentTime = DateTime.now();

  print(employeeId);
  print(currentTime);

  // const example (compile-time)
  const appName = "eHRMS";
  const pi = 3.14159;

  print(appName);
  print(pi);
}