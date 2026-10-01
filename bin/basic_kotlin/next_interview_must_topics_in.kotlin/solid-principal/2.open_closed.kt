/*
==========================================================
HOW TO RUN
  kotlinc -script 2.open_closed.kt
==========================================================
Open for extension, closed for modification.
Add a new shape without changing AreaCalculator.
==========================================================
*/

interface Shape {
    fun area(): Double
}

class Circle(val r: Double) : Shape {
    override fun area() = 3.14 * r * r
}

class Square(val side: Double) : Shape {
    override fun area() = side * side
}

fun total(shapes: List<Shape>) = shapes.sumOf { it.area() }

fun main() {
    println(total(listOf(Circle(2.0), Square(3.0))))
}

