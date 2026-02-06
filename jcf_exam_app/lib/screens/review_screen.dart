import 'package:flutter/material.dart';
import '../models/question.dart';
import '../theme/app_theme.dart';

class ReviewScreen extends StatefulWidget {
  final Test test;
  final List<int?> userAnswers;

  const ReviewScreen({
    super.key,
    required this.test,
    required this.userAnswers,
  });

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  int currentQuestion = 0;

  void nextQuestion() {
    if (currentQuestion < widget.test.questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    }
  }

  void previousQuestion() {
    if (currentQuestion > 0) {
      setState(() {
        currentQuestion--;
      });
    }
  }

  void goToQuestion(int index) {
    setState(() {
      currentQuestion = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.test.questions[currentQuestion];
    final userAnswer = widget.userAnswers[currentQuestion];
    final isCorrect = userAnswer == question.correctAnswer;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        'Review Answers',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    // Status Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isCorrect
                            ? AppTheme.successColor.withOpacity(0.3)
                            : AppTheme.dangerColor.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isCorrect ? Icons.check_circle : Icons.cancel,
                            color: isCorrect
                                ? AppTheme.successColor
                                : AppTheme.dangerColor,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isCorrect ? 'Correct' : 'Incorrect',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Question Card
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Question Number
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Question ${currentQuestion + 1} of ${widget.test.questions.length}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.primaryColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Question Text
                      Text(
                        question.question,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Options
                      Expanded(
                        child: ListView.builder(
                          itemCount: question.options.length,
                          itemBuilder: (context, index) {
                            final isUserAnswer = userAnswer == index;
                            final isCorrectAnswer =
                                question.correctAnswer == index;

                            Color backgroundColor;
                            Color borderColor;
                            Color textColor;
                            IconData? trailingIcon;
                            Color? iconColor;

                            if (isCorrectAnswer) {
                              backgroundColor =
                                  AppTheme.successColor.withOpacity(0.1);
                              borderColor = AppTheme.successColor;
                              textColor = AppTheme.successColor;
                              trailingIcon = Icons.check_circle;
                              iconColor = AppTheme.successColor;
                            } else if (isUserAnswer && !isCorrectAnswer) {
                              backgroundColor =
                                  AppTheme.dangerColor.withOpacity(0.1);
                              borderColor = AppTheme.dangerColor;
                              textColor = AppTheme.dangerColor;
                              trailingIcon = Icons.cancel;
                              iconColor = AppTheme.dangerColor;
                            } else {
                              backgroundColor = AppTheme.backgroundColor;
                              borderColor = Colors.transparent;
                              textColor = AppTheme.textPrimary;
                            }

                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: backgroundColor,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: borderColor,
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      color: isCorrectAnswer
                                          ? AppTheme.successColor
                                          : isUserAnswer
                                              ? AppTheme.dangerColor
                                              : Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: isCorrectAnswer
                                            ? AppTheme.successColor
                                            : isUserAnswer
                                                ? AppTheme.dangerColor
                                                : AppTheme.textSecondary
                                                    .withOpacity(0.3),
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        String.fromCharCode(65 + index),
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: (isCorrectAnswer || isUserAnswer)
                                              ? Colors.white
                                              : AppTheme.textSecondary,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      question.options[index],
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: textColor,
                                        fontWeight:
                                            (isCorrectAnswer || isUserAnswer)
                                                ? FontWeight.w600
                                                : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                  if (trailingIcon != null)
                                    Icon(
                                      trailingIcon,
                                      color: iconColor,
                                      size: 24,
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      // Legend
                      if (!isCorrect)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.backgroundColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.info_outline,
                                size: 18,
                                color: AppTheme.textSecondary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                userAnswer == null
                                    ? 'You did not answer this question'
                                    : 'Your answer was incorrect',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              // Navigation
              Container(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Question Indicators
                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: widget.test.questions.length,
                        itemBuilder: (context, index) {
                          final wasCorrect = widget.userAnswers[index] ==
                              widget.test.questions[index].correctAnswer;
                          final isCurrent = index == currentQuestion;
                          return GestureDetector(
                            onTap: () => goToQuestion(index),
                            child: Container(
                              width: 36,
                              height: 36,
                              margin: const EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: isCurrent
                                    ? Colors.white
                                    : wasCorrect
                                        ? AppTheme.successColor
                                        : AppTheme.dangerColor,
                                borderRadius: BorderRadius.circular(10),
                                border: isCurrent
                                    ? Border.all(
                                        color: Colors.white,
                                        width: 2,
                                      )
                                    : null,
                              ),
                              child: Center(
                                child: isCurrent
                                    ? Text(
                                        '${index + 1}',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: AppTheme.primaryColor,
                                        ),
                                      )
                                    : Icon(
                                        wasCorrect
                                            ? Icons.check
                                            : Icons.close,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Navigation Buttons
                    Row(
                      children: [
                        if (currentQuestion > 0)
                          Expanded(
                            child: GestureDetector(
                              onTap: previousQuestion,
                              child: Container(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.arrow_back, color: Colors.white),
                                    SizedBox(width: 8),
                                    Text(
                                      'Previous',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        if (currentQuestion > 0) const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: currentQuestion <
                                    widget.test.questions.length - 1
                                ? nextQuestion
                                : () => Navigator.pop(context),
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: currentQuestion <
                                          widget.test.questions.length - 1
                                      ? [
                                          const Color(0xFF3B82F6),
                                          const Color(0xFF1E3A8A)
                                        ]
                                      : [
                                          AppTheme.successColor,
                                          const Color(0xFF059669)
                                        ],
                                ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    currentQuestion <
                                            widget.test.questions.length - 1
                                        ? 'Next'
                                        : 'Done',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    currentQuestion <
                                            widget.test.questions.length - 1
                                        ? Icons.arrow_forward
                                        : Icons.check,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
