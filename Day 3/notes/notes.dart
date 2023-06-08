void main() {
  print("LISTS EXAMPLES");
  //creating a list
  List students = [];

  //adding values to a list
  students.add("Ahmad"); // will add 'ahmed' to list AT INDEX 0
  students.add("Fahad"); // will add 'fahed' to list AT INDEX 1
  print(students[0]); // Prints ahmed
  print(students.length); //will print length -> 2
  print(students); // will print [Ahmed, Fahad]

  //creating a list of different types
  List studentList = ["ahmad", "fahad", 12, 6.9];
  print(studentList);

  //dynamic lists
  List<dynamic> student = ["ahmad", "fahad", 12, 6.9, true];
  print("Dynamic List: $student");

  //add list to a list
  List newListStudents = ["ahmad"];
  newListStudents.add(["fahad", "ali"]);
  print("After Adding list to exisiting list $newListStudents");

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
