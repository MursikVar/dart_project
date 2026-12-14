void main() {
  List<int> nums = [1,3,5,6];
  final int target = 7;
  print(a(nums, target));
}

int a(List<int> nums, int target) {
  int max = 0;
  if (nums.contains(target)) {
    return nums.indexOf(target);
  } else {
    nums.forEach(
      (element) {
        if (element < target) {
          max = element;
        }
      },
    );
    return nums.indexOf(max) + 1;
  }
}
