// ===============================================================
// 🔹 DSA PATTERNS — BASIC
// File: 1.basic/1.dsa_patterns.dart
// ===============================================================
// File: dsa_patterns_all_final.dart

// ================= CORE DECISION =================
// pairs→j=i+1 | neighbors→i&i+1 | full→j=0
// sorted→two pointer | range→sliding window | search→binary search

// ================= PATTERN TABLE =================
// (same as your existing — unchanged)

// ================= MAIN =================
void main(){
  print("1 Two Sum: ${pairSum([2,7,11,15],9)}");            // true
  print("2 Sorted: ${isSorted([1,2,3])}");                 // true
  print("3 Freq: ${freq([1,2,2,3])}");                     // {1:1,2:2,3:1}
  print("4 Bubble: ${bubbleSort([5,3,2,1])}");             // [1,2,3,5]
  print("5 Selection: ${selectionSort([5,3,2,1])}");       // [1,2,3,5]
  print("6 Insertion: ${insertionSort([5,3,2,1])}");       // [1,2,3,5]
  print("7 Two Pointer: ${twoPointer([2,7,11,15],9)}");    // true
  print("8 MaxSumK: ${maxSumK([1,2,3,4,5],3)}");           // 12
  print("9 Binary Search: ${binarySearch([1,2,3,4,5],3)}");// 2
  print("10 Triplet: ${tripletSum([1,2,3,4,5],9)}");       // true
  print("11 Prefix: ${prefix([1,2,3])}");                  // [1,3,6]
  print("12 Reverse: ${reverse([1,2,3,4])}");              // [4,3,2,1]
  print("13 Longest Unique: ${longestUnique("abcabcbb")}");// 3
  print("14 FastSlow: ${hasCycle()}");                     // false
  print("15 Hashing: ${twoSumSet([2,7,11,15],9)}");        // true
  print("16 Next Greater: ${nextGreater([2,1,2,4,3])}");   // [4,2,4,-1,-1]
  print("17 Subsets: ${subsets([1,2])}");                  // [[],[1],[1,2],[2]]
  print("18 Matrix Sum: ${matrixSum([[1,2],[3,4]])}");     // 10
  print("19 K Largest: ${kLargest([3,2,1,5,6,4],2)}");     // [5,6]
  print("20 Max Profit: ${maxProfit([7,1,5,3,6,4])}");     // 5
}

// ================= 1. PAIRS =================
// TRACE:
// i=0 → j=1 → 2+7=9 ✅ return true
bool pairSum(List<int>a,int t){
  for(int i=0;i<a.length;i++){
    for(int j=i+1;j<a.length;j++){
      // print("Checking ${a[i]} + ${a[j]}");
      if(a[i]+a[j]==t)return true;
    }
  }
  return false;
}

// ================= 2. ADJACENT =================
// TRACE: compare neighbors → 1<2<3 → true
bool isSorted(List<int>a){
  for(int i=0;i<a.length-1;i++){
    if(a[i]>a[i+1])return false;
  }
  return true;
}

// ================= 3. FULL COMPARE =================
// TRACE: count each element
Map<int,int> freq(List<int>a){
  Map<int,int>m={};
  for(int i=0;i<a.length;i++){
    int c=0;
    for(int j=0;j<a.length;j++){
      if(a[i]==a[j])c++;
    }
    m[a[i]]=c;
  }
  return m;
}

// ================= 4. BUBBLE SORT =================
// TRACE:
// [5,3,2,1] → [3,2,1,5] → [2,1,3,5] → [1,2,3,5]
List<int> bubbleSort(List<int>a){
  for(int i=0;i<a.length-1;i++){
    for(int j=0;j<a.length-i-1;j++){
      if(a[j]>a[j+1]){
        int t=a[j];a[j]=a[j+1];a[j+1]=t;
      }
    }
  }
  return a;
}

// ================= 5. SELECTION SORT =================
// TRACE: find min and swap
List<int> selectionSort(List<int>a){
  for(int i=0;i<a.length;i++){
    int min=i;
    for(int j=i+1;j<a.length;j++){
      if(a[j]<a[min])min=j;
    }
    int t=a[i];a[i]=a[min];a[min]=t;
  }
  return a;
}

// ================= 6. INSERTION SORT =================
// TRACE: shift and insert
List<int> insertionSort(List<int>a){
  for(int i=1;i<a.length;i++){
    int key=a[i],j=i-1;
    while(j>=0&&a[j]>key){
      a[j+1]=a[j];j--;
    }
    a[j+1]=key;
  }
  return a;
}

// ================= 7. TWO POINTER =================
// TRACE: move l/r
bool twoPointer(List<int>a,int t){
  a.sort();
  int l=0,r=a.length-1;
  while(l<r){
    int s=a[l]+a[r];
    if(s==t) {
      return true;
    } else if(s<t)l++;
    else r--;
  }
  return false;
}

// ================= 8. SLIDING WINDOW =================
// TRACE: window shift → 6→9→12
int maxSumK(List<int>a,int k){
  int sum=0;
  for(int i=0;i<k;i++) {
    sum+=a[i];
  }
  int maxSum=sum;
  for(int i=k;i<a.length;i++){
    sum+=a[i]-a[i-k];
    if(sum>maxSum)maxSum=sum;
  }
  return maxSum;
}

// ================= 9. BINARY SEARCH =================
// TRACE: mid=2 → found
int binarySearch(List<int>a,int t){
  int l=0,r=a.length-1;
  while(l<=r){
    int m=(l+r)~/2;
    if(a[m]==t) {
      return m;
    } else if(a[m]<t)l=m+1;
    else r=m-1;
  }
  return -1;
}

// ================= 10. TRIPLETS =================
// TRACE: check all combinations
bool tripletSum(List<int>a,int t){
  for(int i=0;i<a.length;i++){
    for(int j=i+1;j<a.length;j++){
      for(int k=j+1;k<a.length;k++){
        if(a[i]+a[j]+a[k]==t)return true;
      }
    }
  }
  return false;
}

// ================= 11. PREFIX =================
// TRACE: [1,2,3] → [1,3,6]
List<int> prefix(List<int>a){
  List<int>p=List.filled(a.length,0);
  p[0]=a[0];
  for(int i=1;i<a.length;i++){
    p[i]=p[i-1]+a[i];
  }
  return p;
}

// ================= 12. REVERSE =================
// TRACE: swap ends
List<int> reverse(List<int>a){
  int l=0,r=a.length-1;
  while(l<r){
    int t=a[l];a[l]=a[r];a[r]=t;
    l++;r--;
  }
  return a;
}

// ================= 13. SLIDING WINDOW VAR =================
// TRACE: longest substring → 3
int longestUnique(String s){
  Set seen={};
  int l=0,maxLen=0;
  for(int r=0;r<s.length;r++){
    while(seen.contains(s[r])){
      seen.remove(s[l]);l++;
    }
    seen.add(s[r]);
    maxLen = (r-l+1)>maxLen ? (r-l+1) : maxLen;
  }
  return maxLen;
}

// ================= 14. FAST SLOW =================
// TRACE: slow & fast never meet → false
bool hasCycle(){
  List<int>a=[1,2,3,4];
  int slow=0,fast=0;
  while(fast<a.length-1){
    slow+=1;fast+=2;
    if(slow==fast)return true;
  }
  return false;
}

// ================= 15. HASHMAP =================
// TRACE: store seen → check complement
bool twoSumSet(List<int>a,int t){
  Set<int>s={};
  for(int x in a){
    if(s.contains(t-x))return true;
    s.add(x);
  }
  return false;
}

// ================= 16. MONOTONIC STACK =================
// TRACE: next greater elements
List<int> nextGreater(List<int>a){
  List<int>res=List.filled(a.length,-1);
  List<int>st=[];
  for(int i=0;i<a.length;i++){
    while(st.isNotEmpty&&a[i]>a[st.last]){
      res[st.removeLast()]=a[i];
    }
    st.add(i);
  }
  return res;
}

// ================= 17. RECURSION =================
// TRACE: build subsets
List<List<int>> subsets(List<int>a){
  List<List<int>>res=[];
  void backtrack(int start,List<int>path){
    res.add(List.from(path));
    for(int i=start;i<a.length;i++){
      path.add(a[i]);
      backtrack(i+1,path);
      path.removeLast();
    }
  }
  backtrack(0,[]);
  return res;
}

// ================= 18. MATRIX =================
// TRACE: sum all elements
int matrixSum(List<List<int>>m){
  int sum=0;
  for(int i=0;i<m.length;i++){
    for(int j=0;j<m[0].length;j++){
      sum+=m[i][j];
    }
  }
  return sum;
}

// ================= 19. HEAP =================
// TRACE: sort → take last k
List<int> kLargest(List<int>a,int k){
  a.sort();
  return a.sublist(a.length-k);
}

// ================= 20. GREEDY =================
// TRACE: track min + max profit
int maxProfit(List<int>a){
  int minPrice=a[0],profit=0;
  for(int i=1;i<a.length;i++){
    if(a[i]<minPrice) {
      minPrice=a[i];
    } else if(a[i]-minPrice>profit)profit=a[i]-minPrice;
  }
  return profit;
}