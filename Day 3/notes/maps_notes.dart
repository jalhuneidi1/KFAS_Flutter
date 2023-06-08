/*
 * maps join relating code together, similar to JS objects
 * has key:value pairs    -> Map map = {key: value}
 * each key:value pair is seperated by a comma
 * */
void main() {
  Map person = {"name": "ali", "height": 1.80, "age": 30};

  print(person);
  print(person[
      0]); // will print null, indexing does not work the same as for arrays/Lists
  //rather than using index values, use the key that is set in order to find a value in a ma
  print(person["name"]); // will print ali

  //seeing map entries
  print(person
      .entries); //will print (MapEntry(name: ali), MapEntry(height: 1.8), MapEntry(age: 30))

  //to find keys and values
  print(person.keys); // will print (name, height, age)
  print(person.keys.last);
  print(person.values);
}
