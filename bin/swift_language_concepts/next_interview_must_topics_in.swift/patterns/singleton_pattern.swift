/*
HOW TO RUN: swift singleton_pattern.swift
Only one instance in the whole app.
*/
class AppService {
    static let shared = AppService()
    private init() {}
    func show() { print("one instance") }
}

func main() {
    AppService.shared.show()
    AppService.shared.show()
}

main()
