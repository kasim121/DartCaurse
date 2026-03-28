/*
PROBLEM: Merge Sorted Array (LeetCode 88)

LEETCODE EDGE CASE INPUTS EXPLAINED:

CASE 1 (Normal case):
nums1=[1,2,3,0,0,0], m=3
nums2=[2,5,6], n=3
nums1 valid part=[1,2,3], nums2=[2,5,6]
We merge from the end, placing largest values first.
Final nums1=[1,2,2,3,5,6]

CASE 2 (nums2 empty):
nums1=[1], m=1
nums2=[], n=0
nums2 has no elements, so nothing is merged.
nums1 stays same.
Final nums1=[1]

CASE 3 (nums1 empty):
nums1=[0], m=0
nums2=[1], n=1
nums1 has no valid elements, only space.
We copy nums2[0] into nums1[0].
Final nums1=[1]

CASE 4 (all zeros):
nums1=[0,0,0], m=0
nums2=[0,0,0], n=3
All values copied from nums2.
Final nums1=[0,0,0]

CASE 5 (duplicates):
nums1=[-1,0,0,3,3,0,0,0], m=5
nums2=[1,2,2], n=3
Duplicates are merged in sorted order.
Final nums1=[-1,0,0,1,2,2,3,3]

TIME COMPLEXITY: O(m+n)
SPACE COMPLEXITY: O(1) (in-place)
*/
void merge(List<int> nums1,int nums1Count,List<int> nums2,int nums2Count){
  int indexNums1=nums1Count-1;      // last valid element in nums1
  int indexNums2=nums2Count-1;      // last element in nums2
  int writeIndex=nums1Count+nums2Count-1; // position to write next value
  while(indexNums1>=0&&indexNums2>=0){
    if(nums1[indexNums1]>nums2[indexNums2]){
      nums1[writeIndex]=nums1[indexNums1];
      indexNums1--;
    }else{
      nums1[writeIndex]=nums2[indexNums2];
      indexNums2--;
    }
    writeIndex--;
  }
  while(indexNums2>=0){
    nums1[writeIndex]=nums2[indexNums2];
    indexNums2--;
    writeIndex--;
  }
}

void main(){
  List<int> nums1=[1,2,3,0,0,0];
  merge(nums1,3,[2,5,6],3);
  print(nums1); // [1,2,2,3,5,6]

  nums1=[1];
  merge(nums1,1,[],0);
  print(nums1); // [1]

  nums1=[0];
  merge(nums1,0,[1],1);
  print(nums1); // [1]

  nums1=[0,0,0];
  merge(nums1,0,[0,0,0],3);
  print(nums1); // [0,0,0]

  nums1=[-1,0,0,3,3,0,0,0];
  merge(nums1,5,[1,2,2],3);
  print(nums1); // [-1,0,0,1,2,2,3,3]
}

