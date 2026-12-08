class AIInsight {
  final String summary;

  const AIInsight({
    required this.summary,
  });

  factory AIInsight.fromJson(Map<String, dynamic> json) {
    return AIInsight(
      summary: json['summary'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'summary': summary,
    };
  }
}