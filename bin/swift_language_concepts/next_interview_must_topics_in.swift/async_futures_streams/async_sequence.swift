/*
==========================================================
HOW TO RUN
  swift async_sequence.swift
==========================================================
WHAT IS ASYNC SEQUENCE
Swift AsyncStream / AsyncSequence gives values over time.
Like many events, one after another.
==========================================================
*/

func main() async {
    let stream = AsyncStream<Int> { cont in
        for n in 1...3 { cont.yield(n) }
        cont.finish()
    }

    for await n in stream {
        print("value \(n)")
    }
}

await main()
