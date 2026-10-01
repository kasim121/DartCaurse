/*
HOW TO RUN: swift event_loop.swift
Swift RunLoop / main thread runs work in order.
*/

func main() {
    print("1. Main start")
    print("2. Sync work")
    print("3. Main end")
}

main()
