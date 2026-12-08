import 'package:mainsupabase_projuct/features/daily_challenges/models/challenge_difficulty.dart';
import 'package:mainsupabase_projuct/features/daily_challenges/models/challenge_model.dart';
import 'package:mainsupabase_projuct/features/daily_challenges/models/journey_progress_model.dart';
import 'package:mainsupabase_projuct/features/daily_challenges/services/challenge_ai_service.dart';
import 'package:mainsupabase_projuct/features/daily_challenges/challenge_difficulty.dart';
import 'package:mainsupabase_projuct/features/dashboard/models/dashboardata.dart';
import '../services/challenge_service.dart';

class ChallengeRepository {
  final ChallengeService _service = ChallengeService();
  final ChallengeAIService _aiService = ChallengeAIService();

  Future<List<Challenge>>? _inFlightDayRequest;
  int? _inFlightDay;

  Future<List<Challenge>> getChallengesForDay({
    required int day,
    required DashboardData dashboard,
  }) async {
    if (_inFlightDayRequest != null && _inFlightDay == day) {
      return await _inFlightDayRequest!;
    }

    final future = _fetchOrGenerateChallengesForDay(
      day: day,
      dashboard: dashboard,
    );
    _inFlightDay = day;
    _inFlightDayRequest = future;

    try {
      return await future;
    } finally {
      if (identical(_inFlightDayRequest, future)) {
        _inFlightDayRequest = null;
        _inFlightDay = null;
      }
    }
  }

  Future<List<Challenge>> _fetchOrGenerateChallengesForDay({
    required int day,
    required DashboardData dashboard,
  }) async {
    final existing = await _service.fetchChallengesForDay(day);

    if (existing.isNotEmpty) {
      return existing;
    }

    final currentDay = await _service.getCurrentDay();
    if (day == currentDay) {
      final difficulty = ChallengeDifficultyService.getDifficulty(currentDay);
      final aiResponse = await _aiService.generateChallenges(
        dashboard: dashboard,
        currentDay: currentDay,
        difficulty: difficulty.title,
      );

      await _service.saveTodayChallenges(
        currentDay: currentDay,
        challenges: aiResponse.challenges,
      );

      // Return newly saved challenges
      return await _service.fetchChallengesForDay(currentDay);
    }

    return [];
  }

  Future<int> getCurrentDay() async {
    return await _service.getCurrentDay();
  }

  Future<void> completeChallenge(Challenge challenge, bool completed) async {
    await _service.updateChallengeCompletion(challenge.id, completed);
  }

  Future<void> checkAndUnlockNextDay() async {
    await _service.checkAndUnlockNextDay();
  }

  Future<JourneyProgressModel> getJourneyProgress() async {
    return await _service.getJourneyProgress();
  }
}
