void main() {
  final String s = "   fly me   to   the moon  ";
  final List list = s.split(' ');
  list.remove('');
  String a = list.last;
  print(a);
}
