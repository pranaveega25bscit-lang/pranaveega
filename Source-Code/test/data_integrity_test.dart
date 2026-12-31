import 'package:flutter_test/flutter_test.dart';

import 'package:buywise/data/dispute_data.dart';
import 'package:buywise/data/learning_data.dart';
import 'package:buywise/data/rights_data.dart';
import 'package:buywise/data/safety_data.dart';

void main() {
  group('Buywise educational data integrity', () {
    test('RightsData, SafetyData, and DisputeData topics have non-empty content', () {
      final allTopics = [
        ...RightsData.topics,
        ...SafetyData.topics,
        ...DisputeData.topics,
      ];
      expect(allTopics.length, greaterThanOrEqualTo(10));
      for (final topic in allTopics) {
        expect(topic.id, isNotEmpty);
        expect(topic.title, isNotEmpty);
        expect(topic.summary, isNotEmpty);
        expect(topic.keyPoints, isNotEmpty);
        expect(topic.actionSteps, isNotEmpty);
      }
      expect(SafetyData.checklistItems.length, 7);
    });

    test('LearningData lessons, quiz, and glossary are valid', () {
      expect(LearningData.lessons.length, 5);
      expect(LearningData.quizQuestions.length, 5);
      expect(LearningData.glossary.length, greaterThanOrEqualTo(7));

      for (final q in LearningData.quizQuestions) {
        expect(q.options.length, greaterThanOrEqualTo(3));
        expect(q.correctIndex, inInclusiveRange(0, q.options.length - 1));
        expect(q.explanation, isNotEmpty);
      }
    });
  });
}
