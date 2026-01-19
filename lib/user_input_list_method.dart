import 'dart:io';

void main() {
  List<dynamic> dataList = [];

  print('Enter how many values you want to add:');
  int count = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  if (count <= 0) {
    print(' Invalid count.');
    return;
  }

  for (int i = 0; i < count; i++) {
    print('Enter value ${i + 1}:');
    String input = stdin.readLineSync() ?? '';

    dynamic value;

    if (int.tryParse(input) != null) {
      value = int.parse(input);
    } else if (input.toLowerCase() == 'true' ||
        input.toLowerCase() == 'false') {
      value = input.toLowerCase() == 'true';
    } else {
      value = input;
    }

    dataList.add(value);
  }

  print('\nOriginal List');
  print(dataList);

  // shuffle
  if (dataList.isNotEmpty) {
    dataList.shuffle();
    print('\n1. shuffle');
    print(dataList);
  }

  // reversed
  print('\n2. reversed');
  print(dataList.reversed.toList());

  // asMap
  print('\n3. asMap');
  print(dataList.asMap());

  //  whereType
  print('\n4. whereType<int>');
  print(dataList.whereType<int>().toList());

  //  getRange
  print('\n5. getRange');
  if (dataList.length >= 2) {
    print(dataList.getRange(0, 2).toList());
  } else {
    print('Not enough elements for getRange');
  }

  //  replaceRange
  print('\n6. replaceRange');
  if (dataList.isNotEmpty) {
    List<dynamic> replaced = List.from(dataList);
    replaced.replaceRange(0, 1, ['REPLACED']);
    print(replaced);
  }

  // firstWhere
  print('\n7. firstWhere (String)');
  try {
    print(dataList.firstWhere((e) => e is String));
  } catch (e) {
    print(' No String found');
  }

  //  singleWhere
  print('\n8. singleWhere (bool)');
  try {
    print(dataList.singleWhere((e) => e is bool));
  } catch (e) {
    print(' singleWhere failed (0 or multiple matches)');
  }

  //  fold
  print('\n9. fold (combine)');
  String folded = dataList.fold('', (prev, e) => '$prev $e');
  print(folded.trim());

  //reduce
  print('\n10. reduce');
  if (dataList.isNotEmpty) {
    String reduced = dataList
        .map((e) => e.toString())
        .reduce((a, b) => '$a | $b');
    print(reduced);
  } else {
    print(' Cannot reduce empty list');
  }

  //  followedBy
  print('\n11. followedBy');
  print(dataList.followedBy(['Extra', 999]).toList());

  // any
  print('\n12. any (contains int?)');
  print(dataList.any((e) => e is int));

  // every
  print('\n13. every (all String?)');
  print(dataList.every((e) => e is String));

  //  take
  print('\n14. take (2)');
  print(dataList.take(dataList.length >= 2 ? 2 : dataList.length).toList());

  // skip
  print('\n15. skip (2)');
  print(dataList.skip(dataList.length >= 2 ? 2 : dataList.length).toList());
}
