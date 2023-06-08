void main() {
  var value = sum([1, 4, 2, 7]);
  print(value);
}

double sum(List<double> values) {
  double result = 0;
  for (var value in values) {
    result = result + value;
  }
  return result;
}
