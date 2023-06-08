void main() {
  print("QUESTION 1");
  List<int> myValues = [7, 2, 4, 1];
  int sum = 0;

  /*for (int i = 0; i < myValues.length; i++){
    sum = sum + myValues[i];
  }*/
  for (var values in myValues) {
    sum = sum + values;
  }
  //print("${myValues[0]} + ${myValues[1]} + ${myValues[2]} + ${myValues[3]}");
  print("Sum: $sum");
}
