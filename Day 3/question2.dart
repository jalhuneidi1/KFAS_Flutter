void main() {
  print("\nQUESTION 2");
  print(calculate(95));
}

String calculate(int range) {
  var grade;
  if (range >= 90 && range <= 100) {
    grade = 'A';
  } else if (range >= 80 && range <= 89) {
    grade = 'B';
  } else if (range >= 70 && range <= 79) {
    grade = 'C';
  } else if (range >= 60 && range <= 69) {
    grade = 'D';
  } else if (range == 0 && range <= 59) {
    grade = 'F';
  }
  return grade;
}
