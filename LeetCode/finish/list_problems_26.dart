void main() {
  List<int> nums = [1,4,3,5,7,2,4,4,6];
  problems(nums);
}

void problems(List<int> nums){
  List<int> resultList = [];
  nums.sort();
  List<int> result = nums;
  result.forEach((element) {
    if(!resultList.contains(element)){
      resultList.add(element);
    }
  },);
  nums.clear;
  nums = resultList;
  print(resultList);
  print(nums);
}

