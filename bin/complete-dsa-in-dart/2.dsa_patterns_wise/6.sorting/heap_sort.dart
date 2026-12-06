

 // ===============================================================
 // FILE: heap_sort.dart
 // TOPIC: Arrays, Sorting, Binary Heap
 // ALGORITHM: Heap Sort
 // TECHNIQUE: Heapify + Max Heap
 // DIFFICULTY: Medium
 // ===============================================================
 //
 // PROBLEM:
 // Sort an array in ascending order using Heap Sort.
 //
 // Input:  [12, 11, 13, 5, 6, 7]
 // Output: [5, 6, 7, 11, 12, 13]
 //
 // ===============================================================


 // ---------------------------------------------------------------
 // 1. BASIC HEAP SORT
 // ---------------------------------------------------------------

 List<int> heapSortBasic(List<int> nums) {
   List<int> arr = List.from(nums);
   int n = arr.length;

   // Step 1: Build Max Heap
   for (int i = n ~/ 2 - 1; i >= 0; i--) {
     heapifyBasic(arr, n, i);
   }

   // Step 2: Extract maximum one by one
   for (int i = n - 1; i > 0; i--) {
     // Move root (maximum) to the end
     int temp = arr[0];
     arr[0] = arr[i];
     arr[i] = temp;

     // Restore Max Heap
     heapifyBasic(arr, i, 0);
   }

   return arr;
 }


 // ---------------------------------------------------------------
 // 2. HEAPIFY
 // ---------------------------------------------------------------
 //
 // Maintain Max Heap property:
 // Parent >= Left Child
 // Parent >= Right Child
 //
 // Array index formulas:
 //
 // Left Child  = 2 * i + 1
 // Right Child = 2 * i + 2
 // Parent      = (i - 1) ~/ 2
 //
 // ---------------------------------------------------------------

 void heapifyBasic(List<int> arr, int heapSize, int root) {
   int largest = root;

   int left = 2 * root + 1;
   int right = 2 * root + 2;

   // Check left child
   if (left < heapSize && arr[left] > arr[largest]) {
     largest = left;
   }

   // Check right child
   if (right < heapSize && arr[right] > arr[largest]) {
     largest = right;
   }

   // If root is not the largest, swap and continue
   if (largest != root) {
     int temp = arr[root];
     arr[root] = arr[largest];
     arr[largest] = temp;

     heapifyBasic(arr, heapSize, largest);
   }
 }


 // ---------------------------------------------------------------
 // 3. OPTIMIZED HEAPIFY (ITERATIVE)
 // ---------------------------------------------------------------
 //
 // Avoid recursive function calls.
 // Use a while loop to restore Max Heap property.
 //
 // ---------------------------------------------------------------

 void heapifyOptimized(List<int> arr, int heapSize, int root) {
   while (true) {
     int largest = root;

     int left = 2 * root + 1;
     int right = 2 * root + 2;

     if (left < heapSize && arr[left] > arr[largest]) {
       largest = left;
     }

     if (right < heapSize && arr[right] > arr[largest]) {
       largest = right;
     }

     if (largest == root) {
       break;
     }

     int temp = arr[root];
     arr[root] = arr[largest];
     arr[largest] = temp;

     root = largest;
   }
 }


 // ---------------------------------------------------------------
 // 4. OPTIMIZED HEAP SORT
 // ---------------------------------------------------------------

 List<int> heapSortOptimized(List<int> nums) {
   List<int> arr = List.from(nums);
   int n = arr.length;

   // Build Max Heap
   for (int i = n ~/ 2 - 1; i >= 0; i--) {
     heapifyOptimized(arr, n, i);
   }

   // Extract maximum elements
   for (int i = n - 1; i > 0; i--) {
     int temp = arr[0];
     arr[0] = arr[i];
     arr[i] = temp;

     heapifyOptimized(arr, i, 0);
   }

   return arr;
 }


 // ---------------------------------------------------------------
 // 5. MAIN METHOD
 // ---------------------------------------------------------------

 void main() {
   List<int> nums = [12, 11, 13, 5, 6, 7];

   print("Original Array: $nums");

   print("Basic Heap Sort: ${heapSortBasic(nums)}");

   print("Optimized Heap Sort: ${heapSortOptimized(nums)}");
 }
