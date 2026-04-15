// ============================================================
// 🔥 DSA MASTER REVISION FILE (FINAL - FULL PSEUDO)
// ============================================================



// ============================================================
// 📦 SECTION 1: MATH / NUMBER SYSTEM
// ============================================================

// ============================================================
// 1️⃣ ARMSTRONG
// ============================================================
// 📌 PROBLEM:
// Given a number n, check if it is an Armstrong number.
// A number is Armstrong if sum of each digit raised to
// the power of total digit count equals the number itself.
//
// Input:  153
// Output: true   (1³ + 5³ + 3³ = 153)
//
// Input:  123
// Output: false  (1³ + 2³ + 3³ = 36 ≠ 123)

// BRUTE
// digits = []
// while num > 0:
//     digits.add(num % 10)
//     num /= 10
// count = digits.length
// sum = 0
// for d in digits:
//     sum += d^count

// OPTIMAL ⭐
// original = num
// count = number of digits
// sum = 0
// while num > 0:
//     digit = num % 10
//     sum += digit^count
//     num /= 10
// return sum == original



// ============================================================
// 2️⃣ SUM OF DIGITS
// ============================================================
// 📌 PROBLEM:
// Given a non-negative integer n, return the sum of its digits.
//
// Input:  1234
// Output: 10   (1+2+3+4)
//
// Input:  9999
// Output: 36

// BRUTE
// convert num → string
// sum = 0
// for each char:
//     sum += int(char)

// OPTIMAL ⭐
// sum = 0
// while num > 0:
//     sum += num % 10
//     num /= 10
// return sum



// ============================================================
// 3️⃣ REVERSE NUMBER
// ============================================================
// 📌 PROBLEM:
// Given an integer n, return the number with its digits reversed.
//
// Input:  1234
// Output: 4321
//
// Input:  1200
// Output: 21   (leading zeros dropped)

// BRUTE
// convert to string → reverse → parse

// OPTIMAL ⭐
// rev = 0
// while num > 0:
//     digit = num % 10
//     rev = rev * 10 + digit
//     num /= 10
// return rev



// ============================================================
// 4️⃣ FACTORIAL
// ============================================================
// 📌 PROBLEM:
// Given a non-negative integer n, return n! (n factorial).
//
// Input:  5
// Output: 120   (5×4×3×2×1)
//
// Input:  0
// Output: 1

// ITERATIVE ⭐
// result = 1
// for i = 2 to n:
//     result = result * i
// return result

// RECURSIVE
// if n == 0 or 1 → return 1
// return n * f(n-1)



// ============================================================
// 5️⃣ FIBONACCI
// ============================================================
// 📌 PROBLEM:
// Given n, return the nth Fibonacci number (0-indexed).
// Sequence: 0, 1, 1, 2, 3, 5, 8, 13, ...
//
// Input:  6
// Output: 8
//
// Input:  1
// Output: 1

// BRUTE
// if n <= 1 → return n
// return f(n-1) + f(n-2)

// BETTER
// dp[0]=0, dp[1]=1
// for i = 2 to n:
//     dp[i] = dp[i-1] + dp[i-2]

// OPTIMAL ⭐
// a=0, b=1
// for i = 2 to n:
//     next = a + b
//     a = b
//     b = next
// return b



// ============================================================
// 6️⃣ PRIME
// ============================================================
// 📌 PROBLEM:
// Given an integer n, check whether it is a prime number.
// A prime has exactly 2 factors: 1 and itself.
//
// Input:  7
// Output: true
//
// Input:  12
// Output: false  (factors: 1,2,3,4,6,12)

// BRUTE
// if n <=1 → false
// for i = 2 to n-1:
//     if n % i == 0 → false

// OPTIMAL ⭐
// if n <=1 → false
// for i = 2 while i*i <= n:
//     if n % i == 0 → false
// return true




// ============================================================
// 📦 SECTION 2: ARRAYS
// ============================================================

// ============================================================
// 7️⃣ MISSING NUMBER
// ============================================================
// 📌 PROBLEM:
// Given an array of n-1 integers from range [1, n],
// find the one missing number.
//
// Input:  [1, 2, 4, 5]   n=5
// Output: 3
//
// Input:  [2, 3, 4, 5]   n=5
// Output: 1

// BRUTE
// for i = 1 to n:
//     if i not in array → return i

// BETTER
// set = nums.toSet()
// for i = 1 to n:
//     if i not in set → return i

// OPTIMAL ⭐
// n = len + 1
// total = n*(n+1)/2
// sum = sum(nums)
// return total - sum



// ============================================================
// 8️⃣ MOVE ZEROS
// ============================================================
// 📌 PROBLEM:
// Given an array, move all 0s to the end while maintaining
// the relative order of non-zero elements. In-place.
//
// Input:  [0, 1, 0, 3, 12]
// Output: [1, 3, 12, 0, 0]
//
// Input:  [4, 0, 5, 0, 0, 2]
// Output: [4, 5, 2, 0, 0, 0]

// BRUTE
// nonZero = []
// zeroCount = 0
// for num:
//     if num == 0 → zeroCount++
//     else → add to nonZero
// append zeros

// BETTER
// insert = 0
// for i:
//     if arr[i] != 0:
//         arr[insert] = arr[i]
//         insert++
// fill remaining with 0

// OPTIMAL ⭐
// insert = 0
// for i:
//     if arr[i] != 0:
//         swap(arr[i], arr[insert])
//         insert++



// ============================================================
// 9️⃣ ROTATE ARRAY
// ============================================================
// 📌 PROBLEM:
// Given an array, rotate it to the right by k steps.
//
// Input:  [1, 2, 3, 4, 5, 6, 7], k=3
// Output: [5, 6, 7, 1, 2, 3, 4]
//
// Input:  [-1, -100, 3, 99], k=2
// Output: [3, 99, -1, -100]

// BRUTE
// repeat k times:
//     last = removeLast()
//     insert at front

// BETTER
// newArr[n]
// for i:
//     newArr[(i+k)%n] = arr[i]

// OPTIMAL ⭐
// reverse(0,n-1)
// reverse(0,k-1)
// reverse(k,n-1)



// ============================================================
// 🔟 SECOND MAX
// ============================================================
// 📌 PROBLEM:
// Given an array of integers, find the second largest
// distinct element. Return -1 if it doesn't exist.
//
// Input:  [12, 35, 1, 10, 34, 1]
// Output: 34
//
// Input:  [10, 10, 10]
// Output: -1

// BRUTE
// unique = set(nums)
// sort
// return second last

// OPTIMAL ⭐
// firstMax = null
// secondMax = null
// for num:
//     if num > firstMax:
//         secondMax = firstMax
//         firstMax = num
//     else if num != firstMax AND num > secondMax:
//         secondMax = num




// ============================================================
// 📦 SECTION 3: STRINGS
// ============================================================

// ============================================================
// 1️⃣1️⃣ REVERSE STRING
// ============================================================
// 📌 PROBLEM:
// Given a string, return it reversed.
//
// Input:  "hello"
// Output: "olleh"
//
// Input:  "abcde"
// Output: "edcba"

// BRUTE
// build reverse string using concat

// BETTER
// use StringBuffer

// OPTIMAL ⭐
// left=0, right=n-1
// while left<right:
//     swap chars
//     left++, right--



// ============================================================
// 1️⃣2️⃣ PALINDROME
// ============================================================
// 📌 PROBLEM:
// Given a string, check if it reads the same forwards and backwards.
//
// Input:  "racecar"
// Output: true
//
// Input:  "hello"
// Output: false

// BRUTE
// reverse string → compare

// OPTIMAL ⭐
// left=0, right=n-1
// if mismatch → false



// ============================================================
// 1️⃣3️⃣ REVERSE WORDS
// ============================================================
// 📌 PROBLEM:
// Given a sentence, reverse the order of words.
//
// Input:  "the sky is blue"
// Output: "blue is sky the"
//
// Input:  "Hello World"
// Output: "World Hello"

// BRUTE
// split words
// loop backward → build string

// OPTIMAL ⭐
// split → reverse → join



// ============================================================
// 1️⃣4️⃣ ADD ASTERISK BETWEEN
// ============================================================
// 📌 PROBLEM:
// Given a string, insert '*' between every pair of adjacent characters.
//
// Input:  "abc"
// Output: "a*b*c"
//
// Input:  "hello"
// Output: "h*e*l*l*o"

// BRUTE
// for i:
//     result += char
//     if not last → "*"

// OPTIMAL ⭐
// buffer.write(char)
// if not last → buffer.write("*")



// ============================================================
// 1️⃣5️⃣ ADD ASTERISK INDEX
// ============================================================
// 📌 PROBLEM:
// Given a string, insert '*' after characters at even (or odd) indices.
//
// Input:  "abcd"   (after even indices 0,2)
// Output: "a*b c*d"
//
// Input:  "hello"  (after even indices)
// Output: "h*el*lo*"

// OPTIMAL ⭐
// for i:
//     write char
//     if i even/odd → write "*"



// ============================================================
// 1️⃣6️⃣ CHAR FREQUENCY
// ============================================================
// 📌 PROBLEM:
// Given a string, return the frequency count of each character.
//
// Input:  "banana"
// Output: {b:1, a:3, n:2}
//
// Input:  "hello"
// Output: {h:1, e:1, l:2, o:1}

// BRUTE
// for i:
//     count = 0
//     for j:
//         if s[i]==s[j] → count++

// OPTIMAL ⭐
// map = {}
// for ch:
//     map[ch]++




// ============================================================
// 📦 SECTION 4: HASHING
// ============================================================

// ============================================================
// 1️⃣7️⃣ FREQUENCY
// ============================================================
// 📌 PROBLEM:
// Given an array of integers, return the frequency of each element.
//
// Input:  [1, 2, 2, 3, 3, 3]
// Output: {1:1, 2:2, 3:3}
//
// Input:  [4, 4, 4, 4]
// Output: {4:4}

// BRUTE → nested loop

// OPTIMAL ⭐
// map[element]++



// ============================================================
// 1️⃣8️⃣ DUPLICATE
// ============================================================
// 📌 PROBLEM:
// Given an array, find if any element appears more than once.
// Return all duplicates (or just true/false).
//
// Input:  [1, 2, 3, 2, 4]
// Output: [2]
//
// Input:  [1, 2, 3, 4]
// Output: []  (no duplicates)

// BRUTE
// compare all pairs

// BETTER
// sort → check adjacent

// OPTIMAL ⭐
// set = {}
// if seen → duplicate



// ============================================================
// 1️⃣9️⃣ TWO SUM
// ============================================================
// 📌 PROBLEM:
// Given an array and a target, return indices of two numbers
// that add up to target.
//
// Input:  [2, 7, 11, 15], target=9
// Output: [0, 1]   (2+7=9)
//
// Input:  [3, 2, 4], target=6
// Output: [1, 2]   (2+4=6)

// BRUTE
// check all pairs

// BETTER
// sort → two pointer

// OPTIMAL ⭐
// set = {}
// for num:
//     if target-num in set → true
//     add num




// ============================================================
// 📦 SECTION 5: STACK
// ============================================================

// ============================================================
// 2️⃣0️⃣ BRACKETS
// ============================================================
// 📌 PROBLEM:
// Given a string of brackets, check if it is valid.
// Every open bracket must be closed in the correct order.
//
// Input:  "()[]{}"
// Output: true
//
// Input:  "([)]"
// Output: false
//
// Input:  "{[]}"
// Output: true

// BRUTE
// keep removing (), {}, []

// OPTIMAL ⭐
// stack = []
// if open → push
// if close:
//     if mismatch → false
//     pop




// ============================================================
// 📦 SECTION 6: BIT
// ============================================================

// ============================================================
// 2️⃣1️⃣ DIVIDE
// ============================================================
// 📌 PROBLEM:
// Given two integers dividend and divisor, divide them
// without using multiplication, division, or mod operator.
//
// Input:  dividend=10, divisor=3
// Output: 3
//
// Input:  dividend=7, divisor=2
// Output: 3

// BRUTE
// while dividend >= divisor:
//     dividend -= divisor
//     count++

// OPTIMAL ⭐
// while dividend >= divisor:
//     temp = divisor
//     multiple = 1
//     while dividend >= temp<<1:
//         temp <<=1
//         multiple <<=1
//     dividend -= temp
//     quotient += multiple



// ============================================================
// 2️⃣2️⃣ SWAP
// ============================================================
// 📌 PROBLEM:
// Given two integers a and b, swap their values
// without using a temporary variable.
//
// Input:  a=5, b=10
// Output: a=10, b=5
//
// Input:  a=3, b=7
// Output: a=7, b=3

// BRUTE
// temp=a
// a=b
// b=temp

// BETTER
// a=a+b
// b=a-b
// a=a-b

// OPTIMAL ⭐
// a=a^b
// b=a^b
// a=a^b




/*
============================================================
🔥 FINAL MEMORY
============================================================

Math → % / power / sqrt
Array → sum / swap / reverse
String → buffer / compare
Hash → map / set
Stack → push/pop
Bit → << / xor

============================================================
🔥 INTERVIEW FLOW
============================================================

Brute → Better → Optimal
Pattern → Explain → Code

============================================================
*/
