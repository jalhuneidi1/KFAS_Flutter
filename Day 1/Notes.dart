/**
 * Flutter -> SDK used to create applications written in dart
 *   - Fast, productive (hot reload), Flexible, minimal code, open source, accessible native features, widgets
 *   - everything is based on a widget
 *   - multiplatform application from a signle codebase
 *  - bmw, stadia, ebay, eBay, google pay, Alibaba, sahel
 * Dart -> language used that is similar 
 *  - 
 * Types: Mobile: Native, crossplatfrom, webview app
 * 
 * Variable -> string, int, double, bool
 * 
 *    example: String name = "Salman";
 *            int myAge = 27;
 *            double myGpa = 3.12;
 * 
 * fucntions start with main method
 *        void main(){
 *          do something
 *        }
 * 
 * String Interpolation -> adding variables together 
 *    ex. int age = 21;
 *        String name = "Salman"
 *        print("My name is $name , I'm ${age}, years old")
 */

void main() {
  String myname = "Jana";
  int myage = 25;
  print(myname);
  print("My name is $myname, and I am ${myage} years old");

  // string interpolation
  String sentence = "My name is $myname, and I am ${myage} years old";

  //built-in functions
  print(sentence.replaceAll('a', 'b'));
  print(sentence.substring(1));
  print(sentence.substring(0, 2));

  // Arithmetic
  int x = 5;
  int y = 10;
  print(x * y);

  //logical operators
  print(x == y);

  //conditional statements
  int age = 90;
  if (age < 90) {
    print("young");
  } else {
    print("old");
  }

  if (age >= 90 && age < 100) {
    print("young");
  } else {
    print("old");
  }

  print("\nexample 1");
  int a = 10;
  int b = 5;
  int c = 3;

  a = b;
  c = a;
  c++;
  b = a + c;
  print(b);

  print("\nexample 2:");
  bool isStudent = true;
  String name = "Ali";

  if (isStudent == true && name == "ali") {
    print("good 1");
  } else if (isStudent == false && name == "Ali") {
    print("good 2");
  } else {
    print("good 3");
  }
}
