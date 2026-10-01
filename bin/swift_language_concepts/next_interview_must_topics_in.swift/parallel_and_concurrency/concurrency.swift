/*
HOW TO RUN: swift concurrency.swift
Concurrency: many tasks in progress over time.
*/
import Foundation

func main() {
    print("Login tapped")
    print("Loader showing")
    Thread.sleep(forTimeInterval: 0.2)
    print("API done")
}

main()
