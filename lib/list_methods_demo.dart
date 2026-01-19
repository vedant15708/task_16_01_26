void main() {
  final colors = <String>['Red', 'Blue', 'Green', 'Yellow'];
  final numbers = <int>[1, 2, 3, 4, 5, 6];
  var words = <String>['one', 'two', 'three'];
  List<Object> mixedList = [1, 'hello', 2.56, 'flutter', 5, 'true'];

  print(colors.sublist(1, 3)); // [Blue, Green]
  print(colors.sublist(3)); // [Yellow]

  numbers.shuffle();
  print(numbers); //prints numbers in random order

  final reversedOrder = numbers.reversed;
  print(reversedOrder); //print numbers in reverse order

  var map = words.asMap(); //{0: one , 1: two , 2: three}
  print(map);
  print(map.keys.toList()); //[0,1,2]

  Iterable<int> integers = mixedList.whereType<int>();
  print(integers); //(1,5)

  final range = colors.getRange(0, 3);
  print(range.join(', ')); //Red , Blue, Green

  final replacements = [6, 7];
  numbers.replaceRange(1, 4, replacements);
  print(numbers); // based on updated list it will give replacements
  numbers.insertAll(1, replacements);
  print(numbers); //  based on updated list it will give replacements

  var result = numbers.firstWhere((element) => element < 5);
  print(result); //first element which is less then 5

  final numbers1 = <int>[1, 2, 3, 4, 5, 6, 7];
  var result1 = numbers1.singleWhere((element) => element < 2);
  print(
    result1,
  ); // 1 only one element match then only give output otherwise show state error

  int sum = numbers.fold(
    0,
    (previousValue, element) => previousValue + element,
  );
  print('Sum: $sum');

  final result2 = numbers.reduce((value, element) => value + element);
  print(result2);

  final result3 = words.fold(
    0,
    (previousValue, element) => previousValue + element.length,
  );

  ///calculating the total length of strings in a list into a single integer.
  print(result3);

  var planets = <String>['Earth', 'Jupiter'];
  var updated = planets.followedBy(['Mars', 'Venus']);
  print(updated);

  var result4 = numbers.any((element) => element >= 5);
  print(result4);

  final planetsByMass = <double, String>{
    0.06: 'Mercury',
    0.81: 'Venus',
    0.11: 'Mars',
  };
  final every = planetsByMass.keys.every((key) => key < 1.0);
  print(every);

  final result5 = numbers.take(4);
  print(result5);

  final result6 = numbers.skip(4);
  print(result6);
}
