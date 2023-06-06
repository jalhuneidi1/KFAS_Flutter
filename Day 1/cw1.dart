void main() {
  print("Question 1:");
  String firstName = "Jana";
  String lastName = "AlHuneidi";
  int myAge = 25;
  String hobby = "Programming";
  print("First Name: $firstName");
  print("Last Name: $lastName");
  print("I'm ${myAge}, my hobby is $hobby");

  print("\n\nQuestion 2:");
  double height = 1.60;
  double weight = 60.5;
  double bmi = weight / (height * height);
  print("BMI : ${bmi}");

  if (bmi < 18.6) {
    print("underweight");
  } else if (bmi > 18.6 && bmi < 24.9) {
    print("normal");
  } else if (bmi > 24.9) {
    print("overweight");
  }

  print("\n\nBonus Question:");
  double tempF = 80.0;
  double tempC = ((tempF - 32) / 1.8);
  String newTempC = tempC.toStringAsFixed(1);
  print("result: $tempF F = $newTempC C");
}
