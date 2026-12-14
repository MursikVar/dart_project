void main(){
  int x = 121;
  bool result;
  result = isPalindrome(x);
  print(result);
}

bool isPalindrome(int x) {
    if(x == x){
      return true;
    }
    else{
      return false;
    }
  }