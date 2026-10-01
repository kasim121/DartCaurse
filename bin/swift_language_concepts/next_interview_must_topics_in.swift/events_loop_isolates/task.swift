/*
==========================================================
HOW TO RUN
  swift task.swift
==========================================================
WHAT IS TASK
Swift does not have Dart Isolate.
Task runs async work. Actor protects shared data.
==========================================================
*/

func main() async {
    print("main")
    await Task {
        print("work inside Task")
    }.value
}

await main()
