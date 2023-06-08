void main() {
  print("\n\n\nLOOPS EXAMPLES");
  //for loop
  List newListStudent = ["ahmad", "fahad", "ali"];
  for (var student in newListStudent) {
    //creates a variable called student that acts on the index it is on, starting from 0
    print(student);
  }

  //for loop with incrementing index
  for (var i = 0; i <= 2; i++) {
    print(i);
  }

  for (var i = 0; i <= newListStudent.length; i++) {
    print(i);
  }
}
