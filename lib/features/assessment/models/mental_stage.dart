enum MentalStage {
  critical,
  overwhelmed,
  recovering,
  stable,
  thriving,
}

extension MentalStageExtension on MentalStage {
  String get title {
    switch (this) {
      case MentalStage.critical:
        return 'Critical';

      case MentalStage.overwhelmed:
        return 'Overwhelmed';

      case MentalStage.recovering:
        return 'Recovering';

      case MentalStage.stable:
        return 'Stable';

      case MentalStage.thriving:
        return 'Thriving';
    }
  }
}