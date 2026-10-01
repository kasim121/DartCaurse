/*
==========================================================
HOW TO RUN
  ./run 01_list_set_map.kt
==========================================================
List  = ordered, can have duplicates
Set   = unique
Map   = key to value
listOf is read-only. mutableListOf can change.
==========================================================
*/

fun main() {
    val list = listOf(1, 2, 2)
    val mList = mutableListOf(1, 2)
    mList.add(3)
    println(list)
    println(mList)

    val set = setOf(1, 2, 2)
    println(set)

    val map = mapOf("name" to "Kasim", "city" to "Pune")
    println(map["name"])
}

