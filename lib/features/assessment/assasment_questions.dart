import 'package:mainsupabase_projuct/features/assessment/models/assasment_catogory.dart';
import 'package:mainsupabase_projuct/features/assessment/models/assasment_models.dart';

class AssessmentQuestions {
  static List<AssessmentQuestionModel> questions = [
    // ==================== CLARITY (Q1 - Q3 | Weight: 30%) ====================
    AssessmentQuestionModel(
      id: "Q1",
      question: "During the past week, how clear and organized did your thoughts feel when making everyday decisions?",
      category: AssessmentCategory.clarity,
      options: [
        AnswerOption(text: "Very Foggy", score: 1),
        AnswerOption(text: "Somewhat Foggy", score: 2),
        AnswerOption(text: "Average", score: 3),
        AnswerOption(text: "Clear", score: 4),
        AnswerOption(text: "Crystal Clear", score: 5),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q2",
      question: "How easy was it for you to identify what truly mattered most each day instead of feeling mentally cluttered?",
      category: AssessmentCategory.clarity,
      options: [
        AnswerOption(text: "Very Difficult", score: 1),
        AnswerOption(text: "Difficult", score: 2),
        AnswerOption(text: "Moderate", score: 3),
        AnswerOption(text: "Easy", score: 4),
        AnswerOption(text: "Very Easy", score: 5),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q3",
      question: "How often did you experience mental fog or confusion when trying to solve a problem this past week?",
      category: AssessmentCategory.clarity,
      options: [
        AnswerOption(text: "Almost Always", score: 1),
        AnswerOption(text: "Often", score: 2),
        AnswerOption(text: "Sometimes", score: 3),
        AnswerOption(text: "Rarely", score: 4),
        AnswerOption(text: "Never", score: 5),
      ],
    ),

    // ==================== STRESS (Q4 - Q6 | Weight: 20%) ====================
    AssessmentQuestionModel(
      id: "Q4",
      question: "During the past week, how often did you feel overwhelmed by everything you had to do?",
      category: AssessmentCategory.stress,
      options: [
        AnswerOption(text: "Never", score: 5),
        AnswerOption(text: "Rarely", score: 4),
        AnswerOption(text: "Sometimes", score: 3),
        AnswerOption(text: "Often", score: 2),
        AnswerOption(text: "Almost Always", score: 1),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q5",
      question: "How easily were you able to unwind and mentally switch off after finishing your daily work or studies?",
      category: AssessmentCategory.stress,
      options: [
        AnswerOption(text: "Very Easily", score: 5),
        AnswerOption(text: "Easily", score: 4),
        AnswerOption(text: "Somewhat", score: 3),
        AnswerOption(text: "With Difficulty", score: 2),
        AnswerOption(text: "Not at All", score: 1),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q6",
      question: "How often did racing thoughts or worry interfere with your rest or sleep this past week?",
      category: AssessmentCategory.stress,
      options: [
        AnswerOption(text: "Never", score: 5),
        AnswerOption(text: "Rarely", score: 4),
        AnswerOption(text: "Sometimes", score: 3),
        AnswerOption(text: "Often", score: 2),
        AnswerOption(text: "Almost Always", score: 1),
      ],
    ),

    // ==================== FOCUS (Q7 - Q9 | Weight: 25%) ====================
    AssessmentQuestionModel(
      id: "Q7",
      question: "During the past week, how easy was it to stay focused on one task?",
      category: AssessmentCategory.focus,
      options: [
        AnswerOption(text: "Very Difficult", score: 1),
        AnswerOption(text: "Difficult", score: 2),
        AnswerOption(text: "Average", score: 3),
        AnswerOption(text: "Easy", score: 4),
        AnswerOption(text: "Very Easy", score: 5),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q8",
      question: "How often did you find yourself switching between apps, tabs, or tasks without finishing what you started?",
      category: AssessmentCategory.focus,
      options: [
        AnswerOption(text: "Almost Always", score: 1),
        AnswerOption(text: "Often", score: 2),
        AnswerOption(text: "Sometimes", score: 3),
        AnswerOption(text: "Rarely", score: 4),
        AnswerOption(text: "Never", score: 5),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q9",
      question: "When sitting down to work or study, how quickly could you enter a state of deep concentration?",
      category: AssessmentCategory.focus,
      options: [
        AnswerOption(text: "Very Slowly", score: 1),
        AnswerOption(text: "Slowly", score: 2),
        AnswerOption(text: "Moderately", score: 3),
        AnswerOption(text: "Quickly", score: 4),
        AnswerOption(text: "Almost Instantly", score: 5),
      ],
    ),

    // ==================== EMOTION (Q10 - Q12 | Weight: 15%) ====================
    AssessmentQuestionModel(
      id: "Q10",
      question: "During the past week, how balanced and steady did your mood feel from day to day?",
      category: AssessmentCategory.emotion,
      options: [
        AnswerOption(text: "Very Unsteady", score: 1),
        AnswerOption(text: "Somewhat Unsteady", score: 2),
        AnswerOption(text: "Neutral", score: 3),
        AnswerOption(text: "Mostly Steady", score: 4),
        AnswerOption(text: "Very Balanced", score: 5),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q11",
      question: "When unexpected setbacks or frustrations happened, how well were you able to stay calm and recover?",
      category: AssessmentCategory.emotion,
      options: [
        AnswerOption(text: "Very Poorly", score: 1),
        AnswerOption(text: "Poorly", score: 2),
        AnswerOption(text: "Moderately", score: 3),
        AnswerOption(text: "Well", score: 4),
        AnswerOption(text: "Very Well", score: 5),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q12",
      question: "How often did you feel genuinely positive, grateful, or energized during the past week?",
      category: AssessmentCategory.emotion,
      options: [
        AnswerOption(text: "Rarely or Never", score: 1),
        AnswerOption(text: "Once or Twice", score: 2),
        AnswerOption(text: "A Few Days", score: 3),
        AnswerOption(text: "Most Days", score: 4),
        AnswerOption(text: "Every Day", score: 5),
      ],
    ),

    // ==================== PRODUCTIVITY (Q13 - Q15 | Weight: 10%) ====================
    AssessmentQuestionModel(
      id: "Q13",
      question: "During the past week, how satisfied were you with the progress you made on your top priorities?",
      category: AssessmentCategory.productivity,
      options: [
        AnswerOption(text: "Very Dissatisfied", score: 1),
        AnswerOption(text: "Dissatisfied", score: 2),
        AnswerOption(text: "Neutral", score: 3),
        AnswerOption(text: "Satisfied", score: 4),
        AnswerOption(text: "Very Satisfied", score: 5),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q14",
      question: "How often did you procrastinate or delay starting important tasks you knew needed to get done?",
      category: AssessmentCategory.productivity,
      options: [
        AnswerOption(text: "Almost Always", score: 1),
        AnswerOption(text: "Often", score: 2),
        AnswerOption(text: "Sometimes", score: 3),
        AnswerOption(text: "Rarely", score: 4),
        AnswerOption(text: "Never", score: 5),
      ],
    ),
    AssessmentQuestionModel(
      id: "Q15",
      question: "How clear and organized did your daily goals feel when starting each morning?",
      category: AssessmentCategory.productivity,
      options: [
        AnswerOption(text: "Not Clear at All", score: 1),
        AnswerOption(text: "Slightly Clear", score: 2),
        AnswerOption(text: "Moderately Clear", score: 3),
        AnswerOption(text: "Very Clear", score: 4),
        AnswerOption(text: "Crystal Clear", score: 5),
      ],
    ),
  ];
}