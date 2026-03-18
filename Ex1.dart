Map<String, int> classifyScores(List<int> scores) {
  Map<String, int> result = {
    'A': 0,
    'B': 0,
    'C': 0,
    'D': 0,
    'F': 0
  };

  for (var score in scores) {
    String grade = switch (score ~/ 10) {
      10 || 9 => 'A',
      8 => 'B',
      7 => 'C',
      6 => 'D',
      _ => 'F'
    };

    result[grade] = result[grade]! + 1;
  }

  return result;
}

void main() {
  List<int> scores = [95, 82, 67, 91, 73, 58, 88, 45, 76, 99];
  print(classifyScores(scores));
}