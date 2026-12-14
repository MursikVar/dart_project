/*Учитывая массив целых чисел nums и целое число target, верните индексы двух чисел таким образом, чтобы они в сумме равнялись target.

Вы можете предположить, что каждый ввод будет иметь ровно одно решение, и вы не можете использовать один и тот же элемент дважды.

Вы можете вернуть ответ в любом порядке.

Пример 1:

Входные данные: nums = [2,7,11,15], target = 9
Выходные данные: [0,1]
Пояснение: Поскольку nums[0] + nums[1] == 9, мы возвращаем [0, 1].
Пример 2:

Входные данные: nums = [3,2,4], target = 6
Выходные данные: [1,2]
Пример 3:

Входные данные: nums = [3,3], target = 6
Выходные данные: [0,1]
 
Ограничения:

2 <= nums.length <= 104
-109 <= nums[i] <= 109
-109 <= target <= 109
Существует только один верный ответ.
 

Дополнительный вопрос: Можете ли вы придумать алгоритм, который будет короче O(n2) временная сложность?*/


void main() {
  // int target = 9;
  // List<int> nums = [2, 7, 11, 15];
  print(Solution);
}

class Solution {
  List<int> twoSum(List<int> nums, int target) {
    Map<int, int> numMap = {};

    for (int i = 0; i < nums.length; i++) {
      int complement = target - nums[i];

      if (numMap.containsKey(complement)) {
        return [numMap[complement]!, i];
      }

      numMap[nums[i]] = i;
    }
    throw Exception("No two sum solution");
  }
}
