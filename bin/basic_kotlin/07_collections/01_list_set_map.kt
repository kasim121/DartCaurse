/*
==========================================================
HOW TO RUN
  ./run 01_list_set_map.kt
==========================================================
SPEAKING ANSWER

WHAT IS LIST
List is ordered. It can have duplicates.

WHAT IS SET
Set stores unique values only.

WHAT IS MAP
Map stores a key to a value.

listOf / setOf / mapOf are read-only.
mutableListOf can add or remove.

Interview:
"I use List for order, Set for unique, Map for lookup by key."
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
