/*
HOW TO RUN: swift parallelism.swift
Parallelism: work can run at the same time.
*/
import Foundation

func main() {
    let g = DispatchGroup()
    g.enter()
    DispatchQueue.global().async {
        print("core work A")
        g.leave()
    }
    g.enter()
    DispatchQueue.global().async {
        print("core work B")
        g.leave()
    }
    g.wait()
}

main()
