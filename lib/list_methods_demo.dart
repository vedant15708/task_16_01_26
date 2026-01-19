void main() {
  final colors = <String>['Red', 'Blue', 'Green', 'Yellow'];
  final numbers = <int>[1, 2, 3, 4, 5, 6];
  var words = <String>['one', 'two', 'three'];
  List<Object> mixedList = [1, 'hello', 2.56, 'flutter', 5, 'true'];

  print(colors.sublist(1, 3));
  print(colors.sublist(3));

  numbers.shuffle();
  print(numbers);

  final reversedOrder = numbers.reversed;
  print(reversedOrder);

  var map = words.asMap();
  print(map);
  print(map.keys.toList());

  Iterable<int> integers = mixedList.whereType<int>();
  print(integers);

  final range = colors.getRange(0, 3);
  print(range.join(', '));

  final replacements = [6, 7];
  numbers.replaceRange(1, 4, replacements);
  print(numbers);
  numbers.insertAll(1, replacements);
  print(numbers);

  var result = numbers.firstWhere((element) => element < 5);
  print(result);

  final numbers1 = <int>[1, 2, 3, 4, 5, 6, 7];
  var result1 = numbers1.singleWhere((element) => element < 2);
  print(result1);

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
