import 'package:flutter/material.dart';
import '../models/question.dart';
import '../theme/app_theme.dart';

class StudyScreen extends StatefulWidget {
  final Test test;
  final Cluster cluster;
  final int testNumber;

  const StudyScreen({
    super.key,
    required this.test,
    required this.cluster,
    required this.testNumber,
  });

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  int currentQuestion = 0;
  bool showAnswer = false;
  int? selectedAnswer;

  void nextQuestion() {
    if (currentQuestion < widget.test.questions.length - 1) {
      setState(() {
        currentQuestion++;
        showAnswer = false;
        selectedAnswer = null;
      });
    }
  }

  void previousQuestion() {
    if (currentQuestion > 0) {
      setState(() {
        currentQuestion--;
        showAnswer = false;
        selectedAnswer = null;
      });
    }
  }

  void selectAnswer(int index) {
    setState(() {
      selectedAnswer = index;
      showAnswer = true;
    });
  }

  void goToQuestion(int index) {
    setState(() {
      currentQuestion = index;
      showAnswer = false;
      selectedAnswer = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.test.questions[currentQuestion];
    final progress = (currentQuestion + 1) / widget.test.questions.length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF059669), Color(0xFF10B981)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.menu_book,
                                  color: Colors.white,
                                  size: 18,
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  'Study Mode',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              'Test ${widget.testNumber}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                        // No timer in study mode - just a placeholder
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.lightbulb,
                                color: Colors.yellow,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'Learn',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Progress Bar
                    Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: progress,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Question ${currentQuestion + 1} of ${widget.test.questions.length}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.7),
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
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                            final isSelected = selectedAnswer == index;
                            final isCorrect = question.correctAnswer == index;

                            Color backgroundColor;
                            Color borderColor;
                            Color textColor;
                            IconData? trailingIcon;

                            if (showAnswer) {
                              if (isCorrect) {
                                backgroundColor = AppTheme.successColor.withValues(alpha: 0.1);
                                borderColor = AppTheme.successColor;
                                textColor = AppTheme.successColor;
                                trailingIcon = Icons.check_circle;
                              } else if (isSelected && !isCorrect) {
                                backgroundColor = AppTheme.dangerColor.withValues(alpha: 0.1);
                                borderColor = AppTheme.dangerColor;
                                textColor = AppTheme.dangerColor;
                                trailingIcon = Icons.cancel;
                              } else {
                                backgroundColor = AppTheme.backgroundColor;
                                borderColor = Colors.transparent;
                                textColor = AppTheme.textPrimary;
                              }
                            } else {
                              if (isSelected) {
                                backgroundColor = AppTheme.primaryColor.withValues(alpha: 0.1);
                                borderColor = AppTheme.primaryColor;
                                textColor = AppTheme.primaryColor;
                              } else {
                                backgroundColor = AppTheme.backgroundColor;
                                borderColor = Colors.transparent;
                                textColor = AppTheme.textPrimary;
                              }
                            }

                            return GestureDetector(
                              onTap: showAnswer ? null : () => selectAnswer(index),
                              child: Container(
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
                                        color: showAnswer
                                            ? (isCorrect
                                                ? AppTheme.successColor
                                                : isSelected
                                                    ? AppTheme.dangerColor
                                                    : Colors.white)
                                            : (isSelected
                                                ? AppTheme.primaryColor
                                                : Colors.white),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: showAnswer
                                              ? (isCorrect
                                                  ? AppTheme.successColor
                                                  : isSelected
                                                      ? AppTheme.dangerColor
                                                      : AppTheme.textSecondary.withValues(alpha: 0.3))
                                              : (isSelected
                                                  ? AppTheme.primaryColor
                                                  : AppTheme.textSecondary.withValues(alpha: 0.3)),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          String.fromCharCode(65 + index),
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: (showAnswer && (isCorrect || isSelected)) ||
                                                    (!showAnswer && isSelected)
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
                                          fontWeight: (showAnswer && isCorrect) || isSelected
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                    if (showAnswer && trailingIcon != null)
                                      Icon(
                                        trailingIcon,
                                        color: isCorrect
                                            ? AppTheme.successColor
                                            : AppTheme.dangerColor,
                                        size: 24,
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      // Hint/Instruction
                      if (!showAnswer)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.touch_app,
                                size: 18,
                                color: AppTheme.primaryColor,
                              ),
                              SizedBox(width: 8),
                              Text(
                                'Tap an answer to reveal if it\'s correct',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: AppTheme.primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      if (showAnswer)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: selectedAnswer == question.correctAnswer
                                ? AppTheme.successColor.withValues(alpha: 0.1)
                                : AppTheme.dangerColor.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                selectedAnswer == question.correctAnswer
                                    ? Icons.celebration
                                    : Icons.info_outline,
                                size: 18,
                                color: selectedAnswer == question.correctAnswer
                                    ? AppTheme.successColor
                                    : AppTheme.dangerColor,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  selectedAnswer == question.correctAnswer
                                      ? 'Correct! Well done!'
                                      : 'The correct answer is ${String.fromCharCode(65 + question.correctAnswer)}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: selectedAnswer == question.correctAnswer
                                        ? AppTheme.successColor
                                        : AppTheme.dangerColor,
                                  ),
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
                                    : Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(10),
                                border: isCurrent
                                    ? Border.all(
                                        color: Colors.white,
                                        width: 2,
                                      )
                                    : null,
                              ),
                              child: Center(
                                child: Text(
                                  '${index + 1}',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: isCurrent
                                        ? AppTheme.successColor
                                        : Colors.white.withValues(alpha: 0.7),
                                  ),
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
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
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
                            onTap: currentQuestion < widget.test.questions.length - 1
                                ? nextQuestion
                                : () => Navigator.pop(context),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    currentQuestion < widget.test.questions.length - 1
                                        ? 'Next'
                                        : 'Done',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.successColor,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    currentQuestion < widget.test.questions.length - 1
                                        ? Icons.arrow_forward
                                        : Icons.check,
                                    color: AppTheme.successColor,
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
