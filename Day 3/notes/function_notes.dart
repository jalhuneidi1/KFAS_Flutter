/*
 *  WRITING FUNCTIONS
 * 
 * creates reusuable code
 * 
 * */

void main() {
  String name = "ali";
  // myFunc("jana");
  //myFunc(name);
  // print(myFunc); // will print "closure func", indicating it is a function
  func(name, 30);
  multiplyNum(5, 7); // will not print anything

  double result = multiplyNum(5, 7);
  print("result: $result");
  print(multiplyNum(2, 2));

  print(subtractNum);
  print(subtractNum(19, 5));
  print(subtractNum(1, 7));

  // print(greet('Ali'));    //because the function is of type void, there is no return values that can be printed
  oldGreet("Jana");
  greet('Ali');
}

/*
void myFunc(String name){
  print("Hello World!");
  print(name);
}
*/

void func(String name, int age) {
  //cannot include return as it is a fucntion of type void
  print(name);
  print(age);
}

//specifying return type of function
double multiplyNum(double a, double b) {
  return a * b;
}

double subtractNum(double a, double b) {
  return a - b;
  //print(a - b); // throws an error
}

void oldGreet(String name) {
  print("Hello $name");
}

String greet(String name) {
  print("Hello $name");
  return "Hello $name";
}
