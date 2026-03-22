Map<String, int> classifyScores(List<int> scores) {
  final result = {
    'A': 0,
    'B': 0,
    'C': 0,
    'D': 0,
    'F': 0,
  };

  for (var score in scores) {
    final grade = switch (score) {
      >= 90 => 'A',
      >= 80 => 'B',
      >= 70 => 'C',
      >= 60 => 'D',
      _ => 'F',
    };

    result[grade] = result[grade]! + 1;
  }

  return result;
}

void main() {
  var scores = [95, 82, 67, 91, 73, 58, 88, 45, 76, 99];
  print(classifyScores(scores));
}