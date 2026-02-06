class Question {
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String? explanation;

  Question({
    required this.question,
    required this.options,
    required this.correctAnswer,
    this.explanation,
  });
}

class Cluster {
  final int id;
  final String name;
  final String description;
  final String icon;
  final List<Test> tests;

  Cluster({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.tests,
  });
}

class Test {
  final int id;
  final String name;
  final String description;
  final List<Question> questions;

  Test({
    required this.id,
    required this.name,
    required this.description,
    required this.questions,
  });
}

class TestResult {
  final int clusterId;
  final int testId;
  final int score;
  final int totalQuestions;
  final DateTime completedAt;
  final List<int> userAnswers;

  TestResult({
    required this.clusterId,
    required this.testId,
    required this.score,
    required this.totalQuestions,
    required this.completedAt,
    required this.userAnswers,
  });

  double get percentage => (score / totalQuestions) * 100;

  bool get passed => percentage >= 70;
}
