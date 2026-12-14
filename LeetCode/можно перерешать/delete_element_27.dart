void main(){
  List<int> nums = [0,1,2,2,3,0,4,2];
  // List<int> nums = [2,3,3,2];
  int k = 0;
  final int val = 2;
  for(int i=nums.length-1; i>=0; i--){
    if(nums[i] == val)
    {
      k++;
      nums.remove(val);
    }
  }
  print("$k, \n$nums");

}

