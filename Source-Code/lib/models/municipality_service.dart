class MunicipalityService {
  const MunicipalityService({
    required this.id,
    required this.title,
    required this.department,
    required this.summary,
    required this.steps,
    required this.requiredDocuments,
    required this.estimatedTimeline,
    required this.feeSummary,
  });

  final String id;
  final String title;
  final String department;
  final String summary;
  final List<String> steps;
  final List<String> requiredDocuments;
  final String estimatedTimeline;
  final String feeSummary;
}
