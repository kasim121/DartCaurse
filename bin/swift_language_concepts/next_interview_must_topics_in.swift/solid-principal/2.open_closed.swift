/*
HOW TO RUN: swift 2.open_closed.swift
Open for extension, closed for modification.
*/
protocol Shape { func area() -> Double }
class Circle: Shape {
    let r: Double
    init(_ r: Double) { self.r = r }
    func area() -> Double { 3.14 * r * r }
}
class Square: Shape {
    let side: Double
    init(_ side: Double) { self.side = side }
    func area() -> Double { side * side }
}
func total(_ shapes: [Shape]) -> Double {
    shapes.reduce(0) { $0 + $1.area() }
}

func main() {
    print(total([Circle(2), Square(3)]))
}

main()
