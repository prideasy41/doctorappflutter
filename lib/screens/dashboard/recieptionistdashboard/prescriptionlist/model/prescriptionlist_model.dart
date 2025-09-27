class Person {
  int id;
  String name;
  int age;

  Person({required this.id,required this.name, required this.age});
}

// Step 2: Create a list of objects
List<Person> people = [
  Person(id: 1,name: "Prescription 1", age: 2000),
  Person(id: 2,name: "Prescription 2", age: 4000),
  Person(id: 3,name: "Prescription 3", age: 9000),
];